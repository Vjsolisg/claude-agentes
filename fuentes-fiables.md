# Fuentes fiables (registro del verificador)

Fuentes oficiales que han funcionado en verificaciones reales. Solo se añade una fuente cuando se ha leído de verdad y ha servido.
Este repositorio es público: aquí van solo enlaces y referencias oficiales, nunca datos privados.

## Normativa española

| Fuente | Para qué sirve | Patrón de URL | Comprobada |
|---|---|---|---|
| BOE: texto consolidado | Texto vigente, historial de redacciones y fecha de la última actualización | `https://www.boe.es/buscar/act.php?id=BOE-A-AAAA-NNNN` | 29/11/2026 |
| BOE: ficha de análisis | «Referencias posteriores» (qué normas la modifican o derogan) y «Referencias anteriores» | `https://www.boe.es/buscar/doc.php?id=BOE-A-AAAA-NNNN` | 29/11/2026 |

**Letra pequeña:** el BOE avisa de que el texto consolidado es informativo y no tiene valor jurídico. Para citar, usa el BOE original.

## Normativa europea

| Fuente | Para qué sirve | Patrón de URL | Comprobada |
|---|---|---|---|
| Copia del DOUE en el BOE | Texto íntegro en PDF de reglamentos y directivas de la UE | `https://www.boe.es/doue/AAAA/NNNN/L00001-000XX.pdf` | 29/11/2026 |
| ELI de la UE | Identificador oficial permanente de un acto | `http://data.europa.eu/eli/reg/AAAA/NNNN/oj` | 29/11/2026 (solo como referencia) |

**Letra pequeña:** desde los entornos cloud, EUR-Lex (`eur-lex.europa.eu`) devuelve una página vacía cuando se descarga de forma automática. Usa la copia del DOUE en el BOE.

## Limitación conocida en cloud

En las sesiones cloud, WebFetch no resuelve los dominios aunque la red del entorno los permita. La terminal (curl) sí puede descargarlos. Si WebFetch falla, el verificador no debe insistir: tiene que devolver al chat principal la lista de URL oficiales que necesita, para que se descarguen y se le pasen.

## Normas ya verificadas

| Norma | Resultado | Fecha de verificación |
|---|---|---|
| RD 265/2021 (VFU), BOE-A-2021-5868 | Vigente. Última actualización publicada el 18/09/2024. Modificado por la Orden PCM/814/2023 (anexo I) y por el RD 892/2024 (disposición adicional 3.ª). Ninguna derogación. | 29/11/2026 |
| Reglamento (UE) 2026/1738 (circularidad y VFU) | Publicado en el DOUE el 24/07/2026. Entrada en vigor a los 20 días (art. 59.1). Aplicación general desde el 01/09/2028 (art. 59.2). Deroga la Directiva 2000/53/CE desde el 01/09/2028, con disposiciones transitorias hasta 2032 (art. 57.1). | 29/11/2026 |

Volver a verificar cualquier norma antes de usarla si han pasado más de 3 meses desde la última comprobación.
