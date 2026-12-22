# Hola Mundo (Spring Boot, Java 17, Maven)

Aplicación web mínima que responde `Hola Mundo` en `GET /` (puerto 8080).

## Compilar y probar
```
mvn -B package
```
Genera `target/holamundo.jar`.

## Ejecutar en local
```
java -jar target/holamundo.jar
```
Después abrir http://localhost:8080


## DIFERENCIAS ENTRE COBERTURA DE TEST Y ANÁLISIS SAST:

La cobertura de test hace referencia a cuánto código se esta probando en los test, es decir, cuántas líneas de código se han ejecutado en los test unitarios y qué porcentaje representa sobre el total del código fuente.
El análisis SAST evalúa el código fuente sin necesidad de ejecución en busca de brechas de seguridad, vulnerabilidades, malas prácticas...
Ambas prácticas son diferentes una de la otra, pero son totalmente complementarias y muy recomendadas para un análisis completo del código fuente de la aplicación.

## CODEQL o SEMGREP

CodeQL realiza análisis de una mayor profundidad, más adecuados para proyectos con un nivel de complejidad superior.
Semgrep es más rápido y sencillo, además de ser altamente configurable estableciendo una serie de reglas.

Como este proyecto abarca únicamente un "Hola, mundo" se va a emplear Semgrep como herramienta de SAST por su ligereza y rapidez.


## CÓMO EJECUTAR EL PROYECTO

Podemos ejecutar el proyecto descargandonos a través de Docker en la terminal de VSCode con el siguiente comando:

`docker run -d -p 8080:8080 ghcr.io/fradesvn/evaluacion-devops:latest`

Este comando nos descargará la imagen directamente del repositorio y lo lanzará. Podemos comprobar el funcionamiento accediendo a http://localhost:8080