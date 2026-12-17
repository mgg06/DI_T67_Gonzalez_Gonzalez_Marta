# GymFit Manager

Marta González González | 2º DAM | Desarrollo de Interfaces

## Distribución de GymFit Manager · Tema 11

La aplicación de recepción tiene un instalador para Windows 10 y 11 de 64 bits. El paquete lleva el JAR firmado, el lanzador y una copia de Java para poder abrir GymFit en un equipo sin Java instalado

- [GymFit-Manager.jar](distribucion/GymFit-Manager.jar) para abrir con Java 17 o superior de 64 bits en Windows
- `GymFit-Manager-Setup-x64.exe` es el instalador compilado en Inno Setup. El enlace público está pendiente de publicación

### Cómo instalarlo y desinstalarlo

1. Abre `GymFit-Manager-Setup-x64.exe` y acepta la solicitud de permisos de Windows
2. Lee la licencia y acepta para pasar a la carpeta de destino. Se propone `C:\Program Files\GymFit Manager` y el botón **Examinar** permite elegir otra ruta
3. En **Tareas adicionales** puedes crear un acceso directo en el escritorio. Pulsa **Instalar** para ver el progreso de la copia
4. Deja marcada la opción **Abrir GymFit Manager** en la última pantalla o busca el programa en el menú **Inicio**. La primera vez aparecen cuatro fichas de demostración
5. Para quitarlo, cierra GymFit y ve a **Configuración > Aplicaciones**. Busca **GymFit Manager**, elige **Desinstalar** y confirma en el asistente

La versión instalada guarda las fichas en `%LOCALAPPDATA%\GymFit Manager\socios.xml`, en el perfil del usuario. Así se puede guardar un alta aunque el programa esté en `Program Files`. La desinstalación conserva ese archivo por si se vuelve a instalar el programa

### JAR ejecutable

El proyecto sigue usando JavaFX 21.0.2. Maven Shade está configurado en `pom.xml` para reunir las clases, `principal.fxml`, `club.css` y las librerías de JavaFX para el sistema en el que se compila. En el manifiesto aparece `es.marta.gymfit.Launcher` como `Main-Class`. `Launcher` tiene el método `main` y desde ahí se abre `GymFitApp`

```powershell
mvn clean package
java -jar target/GymFit-Manager.jar
```

La compilación deja el JAR sin firmar en `target`. Desde IntelliJ se puede importar `pom.xml` y ejecutar `package` en la ventana de Maven. Para comprobar el JAR firmado que se entrega, usa `java -jar distribucion/GymFit-Manager.jar`

### Firma del JAR

El **keystore** es el fichero que guarda la clave privada y el certificado. El **alias** identifica la clave dentro del fichero. Para GymFit se usa un almacén PKCS12 y el alias `gymfit`. Los comandos piden la contraseña en la terminal y el almacén se guarda fuera del repositorio

```powershell
New-Item -ItemType Directory -Force target/windows
keytool -genkeypair -alias gymfit -keystore ../gymfit.p12 -storetype PKCS12 -keyalg DSA -keysize 2048 -sigalg SHA256withDSA -validity 3650 -dname "CN=Marta González González, OU=Desarrollo de Interfaces, C=ES"
jarsigner -keystore ../gymfit.p12 -storetype PKCS12 -sigalg SHA256withDSA -digestalg SHA-256 -signedjar target/windows/GymFit-Manager.jar target/GymFit-Manager.jar gymfit
jarsigner -verify -verbose -certs target/windows/GymFit-Manager.jar
```

- `META-INF/GYMFIT.SF` contiene resúmenes del manifiesto. El manifiesto guarda las huellas de los archivos firmados del JAR
- `META-INF/GYMFIT.DSA` contiene la firma del `.SF` y el certificado con la clave pública. El bloque lleva la extensión `.DSA` porque la clave es de ese tipo
- `jarsigner` comprueba la integridad del contenido firmado. El certificado es autofirmado y por eso es normal que otro equipo muestre un aviso sobre la confianza del certificado

### Launch4j e Inno Setup

En Launch4j 3.50 abre [`launch4j.xml`](distribucion/launch4j.xml). La salida es `target/windows/GymFit-Manager.exe`, el icono es `gymfit.ico` y el campo **Header** está en **GUI**. El lanzador abre el JAR firmado que tiene al lado y busca primero Java de 64 bits en `runtime`. En **JRE** se indica Java 17 como mínimo

El instalador incluye un entorno de Microsoft Build of OpenJDK 21.0.12.1 preparado con `jlink`. Desde PowerShell, con ese JDK activo, se puede preparar la carpeta antes de compilar el instalador. [Código y notas de la versión de OpenJDK](https://learn.microsoft.com/es-es/java/openjdk/release-notes)

```powershell
jlink --add-modules java.desktop,java.logging,java.scripting,java.xml,jdk.crypto.ec,jdk.jfr,jdk.unsupported,jdk.unsupported.desktop --strip-debug --no-header-files --no-man-pages --compress zip-6 --output target/windows/runtime
```

La carpeta `target/windows` tiene que contener `GymFit-Manager.exe`, `GymFit-Manager.jar` firmado y `runtime`. Abre [`GymFit-Manager.iss`](distribucion/GymFit-Manager.iss) en Inno Setup 6.7.4 y pulsa **Build > Compile**. El instalador sale en `target/instalador/GymFit-Manager-Setup-x64.exe`. El asistente está en español y usa [`licencia.txt`](distribucion/licencia.txt)

### Cómo preparar el DEB en Linux

En Debian 12 de 64 bits se puede recompilar el proyecto para incluir las librerías nativas de JavaFX de Linux. El JAR que se descarga arriba lleva las de Windows. La compilación de Linux se puede firmar con el mismo procedimiento antes de empaquetarla

```bash
sudo apt-get update
sudo apt-get install openjdk-17-jdk maven checkinstall libgtk-3-0
mvn clean package
```

Prepara un lanzador que llame al JAR de `/usr/share/gymfit-manager` y colócalo junto al JAR compilado en `target`. Ejecuta `checkinstall` desde la raíz del proyecto. El paquete depende del entorno gráfico de Java y de GTK

```bash
cat > target/gymfit-manager <<'EOF'
#!/bin/sh
exec java -Dgymfit.instalado=true -jar /usr/share/gymfit-manager/GymFit-Manager.jar "$@"
EOF

sudo checkinstall --type=debian --install=no --default \
  --pkgname=gymfit-manager --pkgversion=1.0.0 --pkgrelease=1 \
  --requires='openjdk-17-jre,libgtk-3-0' --strip=no --stripso=no \
  sh -c 'install -Dm644 target/GymFit-Manager.jar /usr/share/gymfit-manager/GymFit-Manager.jar && install -Dm755 target/gymfit-manager /usr/bin/gymfit-manager'
```

| Operación | Comando | Qué hace |
|---|---|---|
| Instalar | `sudo dpkg -i ./gymfit-manager_1.0.0-1_amd64.deb` | Instala el DEB local. Se abre desde una terminal gráfica con `gymfit-manager` |
| Desinstalar | `sudo apt-get remove gymfit-manager` | Retira el programa y conserva los archivos de configuración del paquete que existan |
| Limpiar | `sudo apt-get clean` | Borra la caché de paquetes descargados por APT. Los programas instalados siguen disponibles |
| Purgar | `sudo apt-get purge gymfit-manager` | Retira el programa y sus archivos de configuración gestionados por APT |

Las fichas de Linux se guardan en `~/.local/share/GymFit Manager/socios.xml`. La carpeta pertenece al usuario y se conserva al quitar o purgar el paquete

### Comprobación de la distribución

El JAR firmado y el lanzador extraído del instalador superaron por separado las 39 comprobaciones de GymFit con el entorno Java 21 incluido. Se abrió la pantalla de recepción, se guardó un alta, se leyó la ficha desde el XML y se comprobó que Deshacer recupera la ficha al eliminarla. Separé los datos de prueba con `--data`

```powershell
target/windows/runtime/bin/java.exe -jar distribucion/GymFit-Manager.jar --verificar --data=target/prueba-distribucion/socios.xml
```

Comparé los 160 archivos extraídos del instalador con los originales. Coinciden el ejecutable, el JAR firmado, el entorno Java y la licencia. La prueba del asistente y de la desinstalación en un Windows limpio está pendiente

## Rediseño de la aplicación · Temas 6 y 7

Para esta práctica he rediseñado la pantalla de altas de GymFit Manager, una aplicación de escritorio para la recepción de un gimnasio. La pantalla original tenía menús poco claros, campos que obligaban a recordar códigos y un botón de borrado que destacaba más que el de guardar

He mantenido el formulario y el listado de socios en una misma ventana. La idea es poder completar un alta, revisar sus datos y comprobar que se ha guardado sin tener que ir cambiando de pantalla

## Cambios de la pantalla

- Los datos tienen etiquetas completas y ejemplos. La fecha se puede escribir o elegir en un calendario y la provincia se selecciona por su nombre
- Las cuotas permiten una sola elección. Las clases tienen casillas para poder marcar varias
- El resumen se actualiza mientras se rellena el formulario. Guardar es la acción principal y Vaciar campos pide confirmación
- La tabla permite buscar, editar, dar de baja, reactivar y eliminar una ficha. El menú contextual tiene cinco acciones, sin submenús
- Deshacer recupera el último cambio guardado de la sesión, también en el archivo de datos

Antes de guardar se comprueban los campos obligatorios, las fechas, los duplicados y el IBAN si se ha escrito. Cuando hay un error, el aviso explica qué revisar y conserva el resto de las entradas

Los menús están organizados en Archivo, Editar, Socios y Ayuda. Se pueden usar Ctrl+N para una nueva alta, Ctrl+S para guardar, Ctrl+F para buscar, Ctrl+Z para deshacer y F1 para consultar la ayuda

## Cómo ejecutar el proyecto

Necesitas un JDK 17 o superior. El proyecto utiliza Maven y JavaFX 21.0.2

1. Abre `pom.xml` en IntelliJ IDEA como proyecto Maven
2. Selecciona el JDK y espera a que termine la sincronización de las dependencias
3. Abre la ventana Maven y ejecuta **Plugins > javafx > javafx:run**

Si tienes Maven instalado, también puedes ejecutarlo desde la carpeta del proyecto:

```bash
mvn javafx:run
```

## Archivos principales

| Archivo | Contenido |
|---|---|
| `principal.fxml` | Distribución de la pantalla y controles |
| `club.css` | Colores, tipografía y estados visuales |
| `ClubController.java` | Acciones del formulario, menús y tabla |
| `Validacion.java` | Comprobaciones de fecha e IBAN |
| `Socio.java` | Datos de cada ficha |
| `Repositorio.java` | Lectura y guardado de los socios |
| `Comprobacion.java` | Pruebas técnicas del funcionamiento |

El FXML y el CSS están en `src/main/resources/es/marta/gymfit`. Las clases Java están en `src/main/java/es/marta/gymfit`. Para editar el diseño, abre `principal.fxml` en Scene Builder

Al ejecutar el proyecto desde el código, los socios se guardan en `datos/socios.xml`. Las cuatro fichas iniciales y las cinco clases disponibles son datos de demostración

## Pruebas realizadas

Se han superado 39 comprobaciones técnicas con JavaFX 21.0.2 y JDK 21, y con JavaFX 26. Entre ellas están el alta de Laura Gómez Ruiz, las validaciones, la búsqueda, la edición, las confirmaciones y la recuperación de datos con Deshacer. La aplicación se ha abierto también desde IntelliJ

Para repetir las pruebas con datos separados de los socios de la aplicación:

```bash
mvn javafx:run -Djavafx.args="--verificar --data=target/comprobacion-01/socios.xml"
```

La carpeta de prueba debe ser nueva. Si repites la comprobación, cambia `comprobacion-01` por otro nombre para empezar con los datos iniciales

El mini test con dos personas sigue pendiente. El informe se añadirá cuando estén recogidos sus resultados y la conclusión
