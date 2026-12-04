
DROP TABLE IF EXISTS bmw_m3_evolucion;

CREATE TABLE bmw_m3_evolucion (
    generacion VARCHAR(30) PRIMARY KEY,
    carroceria VARCHAR(20) NOT NULL,
    year INTEGER NOT NULL,
    cilindrada NUMERIC(3,1) NOT NULL,
    motor VARCHAR(20) NOT NULL,
    cv INTEGER NOT NULL,
    pvp NUMERIC(10,2) NOT NULL,
    pvp_por_cv NUMERIC(10,2) NOT NULL,
    variacion_pvp_vs_e30 NUMERIC(6,1) NOT NULL
);

-- Insertar los 10 registros oficiales de España
INSERT INTO bmw_m3_evolucion (generacion, carroceria, year, cilindrada, motor, cv, pvp, pvp_por_cv, variacion_pvp_vs_e30) VALUES
('E30',            'Coupe',   1986, 2.3, 'L4', 200,  41529.00, 207.65,   0.0),
('E36',            'Coupe',   1992, 3.0, 'L6', 286,  45677.00, 159.71,  10.0),
('E36 Evo',        'Coupe',   1996, 3.2, 'L6', 321,  53145.00, 165.56,  28.0),
('E46',            'Coupe',   2000, 3.2, 'L6', 343,  65300.00, 190.38,  57.2),
('E92',            'Coupe',   2007, 4.0, 'V8', 420,  71900.00, 171.19,  73.1),
('E90',            'Berlina', 2008, 4.0, 'V8', 420,  71500.00, 170.24,  72.2),
('E93',            'Cabrio',  2008, 4.0, 'V8', 420,  81600.00, 194.29,  96.5),
('F80',            'Berlina', 2014, 3.0, 'L6', 431,  86500.00, 200.70, 108.3),
('G80',            'Berlina', 2021, 3.0, 'L6', 510, 111200.00, 218.04, 167.8),
('G80 LCI xDrive', 'Berlina', 2024, 3.0, 'L6', 530, 133300.00, 251.51, 221.0);

-- Consulta de comprobación directa (sin comillas ni espacios)
SELECT 
    generacion,
    carroceria,
    year,
    cilindrada,
    motor,
    cv,
    pvp,
    pvp_por_cv,
    ROUND(pvp_por_cv - (pvp / cv), 2) AS diferencia_revision
FROM bmw_m3_evolucion
ORDER BY year ASC, pvp ASC;

-- Diferencia de precio existente entre el M3 de 1986 y el M3 lanzado en 2024
-- Primera opción: m86 (para M3 de 1986 y m24 para M3 de 2024)
SELECT 
    m86.generacion AS modelo_inicial,
    m86.pvp AS pvp_1986,
    m24.generacion AS modelo_actual,
    m24.pvp AS pvp_2024,
    (m24.pvp - m86.pvp) AS diferencia_euros,
    (m24.cv - m86.cv) AS diferencia_cv,
    ROUND(((m24.pvp - m86.pvp) / m86.pvp) * 100, 1) AS incremento_porcentual
FROM bmw_m3_evolucion m86
inner JOIN bmw_m3_evolucion m24 
  ON m86.generacion = 'E30' 
 AND m24.generacion = 'G80 LCI xDrive';

-- Segunda opcion. solamente busca la cifra global 
SELECT 
    MIN(pvp) AS precio_1986,
    MAX(pvp) AS precio_2024,
    MAX(pvp) - MIN(pvp) AS diferencia_euros,
    MAX(cv) - MIN(cv) AS diferencia_cv
FROM bmw_m3_evolucion; 
 
-- Ordenar de mayor a menor cilindrada (aquí NO se tiene en cuenta el año de fabricación)
SELECT 
    generacion,
    carroceria,
    year,
    cilindrada,
    motor,
    cv,
    pvp
FROM bmw_m3_evolucion
ORDER BY cilindrada DESC, year ASC;
 


