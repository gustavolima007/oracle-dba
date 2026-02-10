-- 🔍 1. Identificar o arquivo perdido e o status
SELECT file#, name, status, error FROM v$datafile_header;

-- 📊 2. Verificar tablespace afetada
SELECT tablespace_name, file_name, status FROM dba_data_files;

-- 🛠️ 3. Colocar o arquivo offline (se necessário para o restore)
-- ALTER DATABASE DATAFILE '<path_to_file>' OFFLINE;

-- ✅ 4. Verificar após o recovery
SELECT name, status FROM v$datafile;
