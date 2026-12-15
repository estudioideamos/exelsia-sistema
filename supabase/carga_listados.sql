-- Carga de clientes y proveedores con sus códigos (listados enviados por Exelsia).
-- Se puede correr más de una vez: actualiza lo que ya existe (por nombre, sin distinguir
-- mayúsculas) y agrega lo que falta. Después de correrlo, revisá en Clientes y en
-- Catálogos > Exportadores que no hayan quedado nombres duplicados.

-- Clientes: código de importador y CUIT
update clientes c
set cod_import = d.cod,
    cuit = coalesce(nullif(c.cuit, ''), d.cuit)
from (values
  ('FRATELLI BRANCA DESTILERIAS SA', '30-50415535-4', '10'),
  ('ACEROS INOXIDABLES FITZNER S.A.', '30-65485684-9', '11'),
  ('GRUPO PROVEEDOR S.R.L', '30-71515316-1', '12'),
  ('SAGETEC SA', '30-71059129-2', '13'),
  ('GENTECH ARGENTINA SA', '30-69476538-2', '14'),
  ('ECOGAS', '30-65827552-2', '15'),
  ('Savino Del Bene Argentina S.A.', '30-70759736-0', '16')
) as d(nombre, cuit, cod)
where lower(trim(c.nombre)) = lower(trim(d.nombre));

insert into clientes (nombre, cuit, cod_import)
select d.nombre, d.cuit, d.cod
from (values
  ('FRATELLI BRANCA DESTILERIAS SA', '30-50415535-4', '10'),
  ('ACEROS INOXIDABLES FITZNER S.A.', '30-65485684-9', '11'),
  ('GRUPO PROVEEDOR S.R.L', '30-71515316-1', '12'),
  ('SAGETEC SA', '30-71059129-2', '13'),
  ('GENTECH ARGENTINA SA', '30-69476538-2', '14'),
  ('ECOGAS', '30-65827552-2', '15'),
  ('Savino Del Bene Argentina S.A.', '30-70759736-0', '16')
) as d(nombre, cuit, cod)
where not exists (
  select 1 from clientes c where lower(trim(c.nombre)) = lower(trim(d.nombre))
);

-- Proveedores (catálogo de exportadores): código
update exportadores e
set cod = d.cod
from (values
  ('BOTH - WELL STEEL FITTINGS CO., LTD', 'AIF1'),
  ('WENZHOU JIANGNAN STEEL PIPE MANUFACTURING CO., LTD.', 'AIF2'),
  ('JACQUET NEDERLAND B.V.', 'AIF3'),
  ('VIRAJ PROFILES LIMITED', 'AIF4'),
  ('HUNAN GREAT STEEL PIPE CO., LTD', 'AIF5'),
  ('QINGDAO BESTFLOW INDUSTRIAL CO., LTD.', 'AIF6'),
  ('WENZHOU JIANNAN TRADING CO LTD', 'AIF7'),
  ('HUNAN STANDARD STEEL CO. , LTD.', 'AIF8'),
  ('QINGDAO FERR HARDWARE CO.,LTD.', 'AIF9'),
  ('SINCOO METAL (SUZHOU) CO LTD', 'AIF10'),
  ('DE VILLIERS ALOE EXPORTES (PTY) LTD', 'BRANCA1'),
  ('FRATELLI BRANCA DISTILLERIE SRL', 'BRANCA2'),
  ('OTTO`S ALOES', 'BRANCA3'),
  ('WORLEE AMERICA LATINA SA', 'BRANCA4'),
  ('TRISELECTA S.A.', 'BRANCA5'),
  ('MARTIN BAUER S.P.A', 'BRANCA6'),
  ('CARLO SESSA SPA', 'BRANCA7'),
  ('ALIAGA S.A.', 'BRANCA8'),
  ('MOSSEL BAY ALOES PTY LTD', 'BRANCA9'),
  ('SACMAR SRL', 'BRANCA10'),
  ('WORLEE NATURPRODUKTE GMBH', 'BRANCA11'),
  ('C.B.G. ACCIAI SPA', 'SAGETEC1'),
  ('COMPAÑIA LICORERA DE NICARAGUA S.A.', 'BRANCA12'),
  ('FZL sp. o.o.', 'BRANCA13'),
  ('STREGA ALBERTI BENEVENTO S.P.A.', 'BRANCA14'),
  ('Müggenburg Pflanzliche Rohstoffe GmbH & Co. KG', 'BRANCA15'),
  ('WESTLAND DAIRY LIMITED', 'GEN1'),
  ('QUEENNUT MACADAMIA INDUSTRIA E COMERCIO DE ALIMENTOS LTDA', 'GEN2'),
  ('ZENNER METERING TECNOLOGY (SHANGAI) LTD', 'ECOGAS1'),
  ('MACALLAN DISTILLERS LTD', 'BRANCA16')
) as d(nombre, cod)
where lower(trim(e.nombre)) = lower(trim(d.nombre));

insert into exportadores (nombre, cod)
select d.nombre, d.cod
from (values
  ('BOTH - WELL STEEL FITTINGS CO., LTD', 'AIF1'),
  ('WENZHOU JIANGNAN STEEL PIPE MANUFACTURING CO., LTD.', 'AIF2'),
  ('JACQUET NEDERLAND B.V.', 'AIF3'),
  ('VIRAJ PROFILES LIMITED', 'AIF4'),
  ('HUNAN GREAT STEEL PIPE CO., LTD', 'AIF5'),
  ('QINGDAO BESTFLOW INDUSTRIAL CO., LTD.', 'AIF6'),
  ('WENZHOU JIANNAN TRADING CO LTD', 'AIF7'),
  ('HUNAN STANDARD STEEL CO. , LTD.', 'AIF8'),
  ('QINGDAO FERR HARDWARE CO.,LTD.', 'AIF9'),
  ('SINCOO METAL (SUZHOU) CO LTD', 'AIF10'),
  ('DE VILLIERS ALOE EXPORTES (PTY) LTD', 'BRANCA1'),
  ('FRATELLI BRANCA DISTILLERIE SRL', 'BRANCA2'),
  ('OTTO`S ALOES', 'BRANCA3'),
  ('WORLEE AMERICA LATINA SA', 'BRANCA4'),
  ('TRISELECTA S.A.', 'BRANCA5'),
  ('MARTIN BAUER S.P.A', 'BRANCA6'),
  ('CARLO SESSA SPA', 'BRANCA7'),
  ('ALIAGA S.A.', 'BRANCA8'),
  ('MOSSEL BAY ALOES PTY LTD', 'BRANCA9'),
  ('SACMAR SRL', 'BRANCA10'),
  ('WORLEE NATURPRODUKTE GMBH', 'BRANCA11'),
  ('C.B.G. ACCIAI SPA', 'SAGETEC1'),
  ('COMPAÑIA LICORERA DE NICARAGUA S.A.', 'BRANCA12'),
  ('FZL sp. o.o.', 'BRANCA13'),
  ('STREGA ALBERTI BENEVENTO S.P.A.', 'BRANCA14'),
  ('Müggenburg Pflanzliche Rohstoffe GmbH & Co. KG', 'BRANCA15'),
  ('WESTLAND DAIRY LIMITED', 'GEN1'),
  ('QUEENNUT MACADAMIA INDUSTRIA E COMERCIO DE ALIMENTOS LTDA', 'GEN2'),
  ('ZENNER METERING TECNOLOGY (SHANGAI) LTD', 'ECOGAS1'),
  ('MACALLAN DISTILLERS LTD', 'BRANCA16')
) as d(nombre, cod)
where not exists (
  select 1 from exportadores e where lower(trim(e.nombre)) = lower(trim(d.nombre))
);
