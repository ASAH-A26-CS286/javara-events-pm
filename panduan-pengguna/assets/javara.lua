-- Filter Pandoc untuk Panduan Pengguna Javara Events.
-- 1. Membungkus isi sebelum page break pertama menjadi halaman sampul (div.sampul).
-- 2. Mengubah blockquote "> **Catatan:** / **Tips:** / **Penting:**" menjadi kotak berwarna.
-- 3. Menandai paragraf keterangan gambar "_Gambar N. ..._" (p.keterangan).
-- 4. Menautkan butir Daftar Isi ke heading yang sesuai agar nomor halamannya terisi otomatis.

local stringify = pandoc.utils.stringify

local function adalah_page_break(blok)
  return blok.t == 'Div' and (blok.attributes.style or ''):find('page%-break') ~= nil
end

local function normal(teks)
  return teks:gsub('%s+', ' '):gsub('^%s+', ''):gsub('%s+$', ''):lower()
end

-- Kotak catatan: jenis diambil dari teks tebal pertama di blockquote.
local JENIS = { catatan = 'catatan', tips = 'tips', penting = 'penting' }

function BlockQuote(bq)
  local pertama = bq.content[1]
  if pertama and (pertama.t == 'Para' or pertama.t == 'Plain') then
    local awal = pertama.content[1]
    if awal and awal.t == 'Strong' then
      local kata = normal(stringify(awal)):match('^(%a+)')
      if kata and JENIS[kata] then
        return pandoc.Div(bq.content, pandoc.Attr('', { 'kotak', 'kotak-' .. JENIS[kata] }))
      end
    end
  end
end

-- Keterangan gambar: paragraf yang isinya hanya teks miring diawali "Gambar".
function Para(p)
  if #p.content == 1 and p.content[1].t == 'Emph' then
    if stringify(p.content[1]):match('^Gambar %w+%.') then
      return pandoc.Div({ pandoc.Para(p.content[1].content) }, pandoc.Attr('', { 'keterangan' }))
    end
  end
end

function Pandoc(doc)
  -- Peta judul heading -> id, untuk Daftar Isi.
  local peta = {}
  for _, b in ipairs(doc.blocks) do
    if b.t == 'Header' and b.identifier ~= '' then
      peta[normal(stringify(b))] = b.identifier
    end
  end

  -- Daftar Isi: butir yang judulnya cocok dengan heading diubah menjadi tautan.
  local di_daftar_isi = false
  for _, b in ipairs(doc.blocks) do
    if b.t == 'Header' then
      di_daftar_isi = normal(stringify(b)) == 'daftar isi'
    elseif adalah_page_break(b) then
      di_daftar_isi = false
    elseif di_daftar_isi and b.t == 'Para' then
      -- Judul kelompok (mis. **Bagian A. Panduan Peserta**) ikut ditautkan.
      local id = peta[normal(stringify(b))]
      if id then
        b.content = { pandoc.Link(b.content, '#' .. id, '', pandoc.Attr('', { 'toc', 'toc-kelompok' })) }
      end
    elseif di_daftar_isi and b.t == 'BulletList' then
      for _, butir in ipairs(b.content) do
        local isi = butir[1]
        if isi and (isi.t == 'Plain' or isi.t == 'Para') then
          local id = peta[normal(stringify(isi))]
          if id then
            isi.content = { pandoc.Link(isi.content, '#' .. id, '', pandoc.Attr('', { 'toc' })) }
          end
        end
      end
    end
  end

  -- Bungkus isi Daftar Isi (setelah heading-nya sampai page break) agar gayanya tidak bocor ke daftar lain.
  local hasil, kumpul, wadah = {}, false, nil
  for _, b in ipairs(doc.blocks) do
    if b.t == 'Header' and normal(stringify(b)) == 'daftar isi' then
      table.insert(hasil, b)
      wadah = pandoc.Div({}, pandoc.Attr('', { 'daftar-isi' }))
      table.insert(hasil, wadah)
      kumpul = true
    elseif kumpul and not adalah_page_break(b) then
      table.insert(wadah.content, b)
    else
      kumpul = false
      table.insert(hasil, b)
    end
  end
  doc.blocks = hasil

  -- Sampul: semua blok sebelum page break pertama.
  local sampul, sisa, ketemu = {}, {}, false
  for _, b in ipairs(doc.blocks) do
    if not ketemu and adalah_page_break(b) then
      ketemu = true
    elseif ketemu then
      table.insert(sisa, b)
    else
      table.insert(sampul, b)
    end
  end
  if ketemu then
    local logo = pandoc.Para({ pandoc.Image({}, 'assets/logo-javara-light.png', '', pandoc.Attr('', { 'logo' })) })
    table.insert(sampul, 1, logo)
    doc.blocks = { pandoc.Div(sampul, pandoc.Attr('', { 'sampul' })) }
    for _, b in ipairs(sisa) do table.insert(doc.blocks, b) end
  end
  return doc
end

return {
  { BlockQuote = BlockQuote, Para = Para },
  { Pandoc = Pandoc },
}
