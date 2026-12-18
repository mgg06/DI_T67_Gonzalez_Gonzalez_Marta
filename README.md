# GymFit Manager

**Marta González González** | 2º DAM | Desarrollo de Interfaces

[Descarga](#descarga) | [Instalación](#cómo-instalarlo-y-desinstalarlo) | [Capturas](#prueba-en-windows-10) | [Empaquetado y firma](#jar-ejecutable) | [Paquete para Linux](#cómo-preparar-el-deb-en-linux) | [Rediseño](#rediseño-de-la-aplicación-temas-6-y-7)

---

## Distribución de GymFit Manager (Tema 11)

En esta tarea he preparado GymFit Manager para instalarlo en los ordenadores de recepción

### Descarga

> El instalador está preparado para **Windows 10 y 11 de 64 bits** e incluye **Java 21**

| Archivo | Para qué sirve |
|---|---|
| [Instalador de Windows de 64 bits](https://github.com/mgg06/DI_T67_Gonzalez_Gonzalez_Marta/releases/download/v1.0.0/GymFit-Manager-Setup-x64.exe) | Instala GymFit con su propia copia de Java. Está en la [versión 1.0.0](https://github.com/mgg06/DI_T67_Gonzalez_Gonzalez_Marta/releases/tag/v1.0.0) |
| [JAR firmado](distribucion/GymFit-Manager.jar) | Permite abrir GymFit por separado con Java 17 o superior de 64 bits en Windows |

Para comprobar que el instalador coincide con el que usé en la prueba, desde PowerShell y en la carpeta donde está descargado se puede ejecutar

```powershell
Get-FileHash .\GymFit-Manager-Setup-x64.exe -Algorithm SHA256
```

La huella que obtuve fue `15E2A54F3F6AC08BE35C5EEE05EE818338577515B54E52C745AA57AD87922B06`

### Cómo instalarlo y desinstalarlo

1. Abrir el instalador y elegir el modo de instalación
   - **Instalar para todos los usuarios** requiere permisos de administrador y propone `C:\Program Files\GymFit Manager`
   - **Instalar para mí solamente** instala el programa en la cuenta actual y propone `%LOCALAPPDATA%\Programs\GymFit Manager`
2. Aceptar la licencia y revisar el destino. Con **Examinar** se puede elegir otra carpeta en ambos modos
3. Decidir si hace falta un acceso directo en el escritorio y pulsar **Instalar**. Durante la copia se ve la barra de progreso
4. Dejar marcada la casilla **Abrir GymFit Manager** para comprobar que arranca. También se puede abrir desde **Inicio**. Si la cuenta todavía no tiene un archivo de socios, aparecen cuatro fichas de demostración
5. Para desinstalarlo, cerrar GymFit y buscar **GymFit Manager** en **Configuración > Aplicaciones**. Desde ahí se puede iniciar y confirmar la desinstalación

He dejado el archivo de socios en `%LOCALAPPDATA%\GymFit Manager\socios.xml` para que se puedan guardar fichas desde una cuenta normal sin escribir en `Program Files`. Al desinstalar, ese XML se conserva y se puede volver a usar si se instala GymFit de nuevo

Si todavía no existe ese XML, GymFit empieza con las cuatro fichas de demostración y crea la carpeta de datos al guardar un alta. Para hacer una copia de las fichas de un ordenador de recepción, el archivo que guardaría es `socios.xml`

### Prueba en Windows 10

El 16 de diciembre probé el instalador en mi equipo con Windows 10 de 64 bits. Elegí **Instalar para mí solamente** y puse la carpeta temporal `GymFit-Prueba` para localizar la copia y quitarla al terminar. En el asistente vi la licencia y la barra de progreso durante la copia. Dejé marcada la casilla para abrir GymFit al terminar y aparecieron las cuatro fichas de demostración en la pantalla de recepción

Las primeras cinco capturas y la confirmación de desinstalación son de la prueba del 16 de diciembre. El 17 repetí la instalación en `GymFit-Prueba-Documentada` para sacar capturas de las opciones, la barra de progreso y los archivos copiados. En la copia instalada también intenté guardar un alta sin nombre y busqué un socio de demostración

#### Capturas del asistente y de la aplicación

| Licencia | Instalación completada |
|---|---|
| ![Acuerdo de licencia en el asistente de GymFit](docs/evidencias/tema-11/01-acuerdo-de-licencia.png) | ![Pantalla final del asistente con la opción de abrir GymFit](docs/evidencias/tema-11/03-instalacion-finalizada.png) |

<details>
<summary>Ver las 14 capturas de la prueba</summary>

| Captura | Qué se ve |
|---|---|
| [Acuerdo de licencia](docs/evidencias/tema-11/01-acuerdo-de-licencia.png) | La licencia que muestra el asistente antes de instalar |
| [Carpeta de destino](docs/evidencias/tema-11/02-carpeta-de-destino.png) | La ruta temporal elegida para la prueba |
| [Instalación finalizada](docs/evidencias/tema-11/03-instalacion-finalizada.png) | La confirmación del asistente y la opción de abrir GymFit |
| [GymFit abierto](docs/evidencias/tema-11/04-gymfit-abierto.png) | La pantalla de recepción de la copia instalada con cuatro fichas de demostración |
| [Desinstalación finalizada](docs/evidencias/tema-11/05-desinstalacion-finalizada.png) | El aviso de que la desinstalación terminó correctamente |
| [Modo de instalación](docs/evidencias/tema-11/06-modo-de-instalacion.png) | El asistente permite elegir una instalación para todos o para la cuenta actual |
| [Destino de la cuenta](docs/evidencias/tema-11/07-destino-de-la-cuenta.png) | En el modo individual se propone la carpeta `Programs` del perfil |
| [Tarea de acceso directo](docs/evidencias/tema-11/08-acceso-directo-opcional.png) | El acceso directo de escritorio se puede dejar sin marcar |
| [Resumen antes de instalar](docs/evidencias/tema-11/09-resumen-antes-de-instalar.png) | El resumen confirma la carpeta temporal antes de copiar los archivos |
| [Progreso de instalación](docs/evidencias/tema-11/10-progreso-de-instalacion.png) | El asistente está extrayendo los módulos de Java en `runtime` |
| [Validación de un alta](docs/evidencias/tema-11/11-validacion-en-la-copia-instalada.png) | La versión instalada pide el nombre cuando se intenta guardar un alta vacía |
| [Búsqueda de un socio](docs/evidencias/tema-11/12-busqueda-de-un-socio.png) | La búsqueda de Alberto reduce la tabla de cuatro fichas a una |
| [Archivos instalados](docs/evidencias/tema-11/13-archivos-instalados.png) | Se copiaron el ejecutable, el JAR, Java, la licencia y el desinstalador |
| [Confirmación de desinstalación](docs/evidencias/tema-11/14-confirmacion-de-desinstalacion.png) | Windows pregunta antes de retirar GymFit y sus componentes |

</details>

<details>
<summary>Ver el progreso, la aplicación abierta y la desinstalación</summary>

**Instalación en curso**

![Barra de progreso al copiar los archivos de GymFit](docs/evidencias/tema-11/10-progreso-de-instalacion.png)

**GymFit abierto desde el asistente**

![Pantalla de recepción de GymFit con cuatro fichas de demostración](docs/evidencias/tema-11/04-gymfit-abierto.png)

**Desinstalación finalizada**

![Aviso de Windows al terminar de desinstalar GymFit](docs/evidencias/tema-11/05-desinstalacion-finalizada.png)

</details>

#### Comprobaciones de la copia instalada

El ejecutable pasó las **39 comprobaciones** con el Java 21 del instalador. Entre otras cosas, comprobé que un alta se guarda en el XML, que se puede volver a leer y que **Deshacer** recupera los datos. También probé el lanzador con `JAVA_HOME` vacío y con solo las rutas de Windows en `PATH`. Las 39 comprobaciones volvieron a pasar con el Java de `runtime`

Comparé el EXE, el JAR y `javaw.exe` de la instalación con los archivos del paquete y coincidían. Después cerré GymFit y comprobé el aviso del desinstalador. Al terminar, ya no estaban la carpeta de prueba ni el acceso directo de Inicio

<details>
<summary>Comando para repetir las comprobaciones</summary>

Primero hay que cerrar GymFit. Si se eligió otra carpeta durante la instalación, hay que ajustar `$instalacion`. Las fichas de prueba y el resultado se guardan aparte, en una carpeta temporal

```powershell
$instalacion = Join-Path $env:LOCALAPPDATA 'Programs\GymFit Manager'
$prueba = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ('GymFit-Verificacion-' + [guid]::NewGuid().ToString('N')))
$datos = Join-Path $prueba.FullName 'socios.xml'
$lanzador = Join-Path $instalacion 'GymFit-Manager.exe'
$resultado = Start-Process -FilePath $lanzador -ArgumentList '--verificar', ('"--data=' + $datos + '"') -Wait -PassThru
if ($resultado.ExitCode -ne 0) { throw 'Falló la comprobación de GymFit' }
Get-Content (Join-Path $prueba.FullName 'verificacion.txt') -Encoding UTF8
```

</details>

### JAR ejecutable

He incluido en el JAR el `principal.fxml` de la pantalla de altas, el estilo de `club.css`, las clases del proyecto y JavaFX 21.0.2 para Windows. El `main` está en `Launcher` y desde ahí se abre `GymFitApp`. En el manifiesto aparece como `Main-Class: es.marta.gymfit.Launcher`

Para el JAR que entrego usé `javac` y `jar`. También he dejado Maven Shade en el `pom.xml` para volver a empaquetar el proyecto desde el código. En el primer intento, Maven necesita descargar las dependencias

```powershell
mvn clean package
java -jar target/GymFit-Manager.jar
```

En IntelliJ se puede abrir `pom.xml` como proyecto Maven y lanzar `package` desde el panel de Maven. Para arrancar la copia firmada que he dejado en el repositorio, el comando es `java -jar distribucion/GymFit-Manager.jar`

### Firma del JAR

Para firmar el JAR usé `jarsigner` con un almacén PKCS12. El **keystore** es el archivo en el que guardé la clave privada y el certificado. El **alias** `gymfit` es el nombre de la entrada que escogí para la firma. He dejado el almacén fuera del repositorio y la contraseña se introduce cuando la pide la terminal

```powershell
New-Item -ItemType Directory -Force target/windows
keytool -genkeypair -alias gymfit -keystore ../gymfit.p12 -storetype PKCS12 -keyalg DSA -keysize 2048 -sigalg SHA256withDSA -validity 3650 -dname "CN=Marta González González, OU=Desarrollo de Interfaces, C=ES"
jarsigner -keystore ../gymfit.p12 -storetype PKCS12 -sigalg SHA256withDSA -digestalg SHA-256 -signedjar target/windows/GymFit-Manager.jar target/GymFit-Manager.jar gymfit
jarsigner -verify -verbose -certs target/windows/GymFit-Manager.jar
```

Al mirar dentro del JAR, encontré los dos archivos de la firma en `META-INF`. `GYMFIT.SF` guarda las huellas del manifiesto y el manifiesto guarda las huellas de los archivos firmados. `GYMFIT.DSA` lleva la firma del `.SF` y el certificado con la clave pública. La extensión `.DSA` viene del tipo de clave que usé

Comprobé el JAR de la entrega con `jarsigner -verify -certs distribucion/GymFit-Manager.jar`. El resultado fue `jar verified.` y salió un aviso porque el certificado es autofirmado. Con esta comprobación he verificado la firma del JAR

### Launch4j e Inno Setup

Para generar `target/windows/GymFit-Manager.exe` usé Launch4j 3.50. Abrí [`launch4j.xml`](distribucion/launch4j.xml), revisé la salida, marqué **GUI** en **Header** y puse `gymfit.ico` como icono. Dejé el mínimo en Java 17 de 64 bits. El EXE abre el JAR que tiene al lado y usa la carpeta `runtime` para encontrar el Java que lleva el instalador

La versión de Java que he incluido es Microsoft Build of OpenJDK 21.0.12.1. Antes de compilar el instalador, preparé la carpeta `runtime` con `jlink` desde PowerShell con ese JDK. [Notas de OpenJDK](https://learn.microsoft.com/es-es/java/openjdk/release-notes)

```powershell
jlink --add-modules java.desktop,java.logging,java.scripting,java.xml,jdk.crypto.ec,jdk.jfr,jdk.unsupported,jdk.unsupported.desktop --strip-debug --no-header-files --no-man-pages --compress zip-6 --output target/windows/runtime
```

Cuando tuve juntos el EXE, el JAR firmado y `runtime` en `target/windows`, abrí [`GymFit-Manager.iss`](distribucion/GymFit-Manager.iss) en Inno Setup 6.7.4. Con **Build > Compile** salió `target/instalador/GymFit-Manager-Setup-x64.exe`. Dejé el asistente en español y le indiqué que leyera [`licencia.txt`](distribucion/licencia.txt)

En el script usé `{autopf}\GymFit Manager` como destino para que el asistente proponga **Program Files** cuando se instala para todos y la carpeta de la cuenta cuando se instala solo para una persona

En la carpeta de instalación quedan `GymFit-Manager.exe`, `GymFit-Manager.jar`, `licencia.txt` y `runtime`. El EXE necesita el JAR y Java en esa carpeta. Para abrirlo desde otro sitio está el acceso directo de Inicio y, si se marcó en el asistente, el del escritorio

### Cómo preparar el DEB en Linux

He dejado los pasos para preparar el DEB en Debian 12 de 64 bits. Primero hay que compilar el proyecto desde Linux para que Maven añada las librerías de JavaFX de ese sistema. El JAR que entrego lleva las de Windows. Si se firma el JAR de Linux, se pueden seguir los mismos pasos de firma

```bash
sudo apt-get update
sudo apt-get install openjdk-17-jdk maven checkinstall libgtk-3-0
mvn clean package
```

El JAR quedaría en `/usr/share/gymfit-manager` y el lanzador en `/usr/bin`. Primero se guarda el lanzador en `target` junto al JAR compilado. El comando de `checkinstall` parte de la raíz del proyecto e incluye esos dos archivos, con Java y GTK como dependencias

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

En Linux, las fichas se guardan en `~/.local/share/GymFit Manager/socios.xml`. Quitar o purgar el paquete con APT conserva ese archivo

---

## Rediseño de la aplicación (Temas 6 y 7)

Para esta práctica he rediseñado la pantalla de altas de GymFit Manager, una aplicación de escritorio para la recepción de un gimnasio. La pantalla original tenía menús poco claros, campos que obligaban a recordar códigos y un botón de borrado que destacaba más que el de guardar

He mantenido el formulario y el listado de socios en una misma ventana. La idea es poder completar un alta, revisar sus datos y comprobar que se ha guardado sin tener que ir cambiando de pantalla

### Cambios de la pantalla

- Los datos tienen etiquetas completas y ejemplos. La fecha se puede escribir o elegir en un calendario y la provincia se selecciona por su nombre
- Las cuotas permiten una sola elección. Las clases tienen casillas para poder marcar varias
- El resumen se actualiza mientras se rellena el formulario. Guardar es la acción principal y Vaciar campos pide confirmación
- La tabla permite buscar, editar, dar de baja, reactivar y eliminar una ficha. El menú contextual tiene cinco acciones, sin submenús
- Deshacer recupera el último cambio guardado de la sesión, también en el archivo de datos

Antes de guardar, hago que el formulario compruebe los campos obligatorios, las fechas, los duplicados y el IBAN si se ha escrito. Cuando hay un error, el aviso explica qué revisar y el resto de los datos se conserva

Organicé los menús en Archivo, Editar, Socios y Ayuda. Dejé Ctrl+N para una nueva alta, Ctrl+S para guardar, Ctrl+F para buscar, Ctrl+Z para deshacer y F1 para abrir la ayuda

### Cómo ejecutar el proyecto

Necesitas un JDK 17 o superior. El proyecto utiliza Maven y JavaFX 21.0.2

1. Abre `pom.xml` en IntelliJ IDEA como proyecto Maven
2. Selecciona el JDK y espera a que termine la sincronización de las dependencias
3. Abre la ventana Maven y ejecuta **Plugins > javafx > javafx:run**

Si tienes Maven instalado, también puedes ejecutarlo desde la carpeta del proyecto

```bash
mvn javafx:run
```

### Archivos principales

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

### Pruebas realizadas

He pasado las 39 comprobaciones con JavaFX 21.0.2 y JDK 21. También las pasé con JavaFX 26 y abrí el proyecto desde IntelliJ. Entre las pruebas están el alta de Laura Gómez Ruiz, las validaciones del formulario, la búsqueda, la edición y las confirmaciones. También comprobé que con **Deshacer** se recuperan los datos guardados

Para hacer estas comprobaciones sin tocar el archivo de socios de la aplicación, uso un `socios.xml` en una carpeta aparte

```bash
mvn javafx:run -Djavafx.args="--verificar --data=target/comprobacion-01/socios.xml"
```

Cada vez que repito la prueba, cambio `comprobacion-01` por el nombre de una carpeta nueva. Así vuelvo a empezar con las fichas de demostración

En el [informe de los temas 6 y 7](docs/DI_T67_Gonzalez_Gonzalez_Marta.pdf) expliqué cómo cambié la interfaz y dejé un ejemplo simulado del mini test. Me queda pendiente hacer ese mini test con dos participantes

## Uso de IA

He usado la ia para que me explique el paso a paso de lo que tengo que hacer, y resolver dudas conceptuales

También he usado la IA para ordenar el README y darle formato
