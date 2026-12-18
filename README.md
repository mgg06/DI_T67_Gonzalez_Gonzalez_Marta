# GymFit Manager

Marta González González | 2º DAM | Desarrollo de Interfaces

## Distribución de GymFit Manager · Tema 11

Para instalar GymFit en otro ordenador de recepción basta con el archivo de Inno Setup. Trae el programa y su copia de Java 21. La versión distribuida está preparada para Windows 10 y 11 de 64 bits.

- [GymFit-Manager.jar](distribucion/GymFit-Manager.jar) es el JAR firmado. Para abrirlo por separado necesitas Java 17 o superior de 64 bits en Windows.
- `GymFit-Manager-Setup-x64.exe` es el instalador. Su enlace de descarga está pendiente de publicación.

Desde PowerShell, ejecuta este comando en la carpeta de descarga para comprobar que el instalador coincide con el de la prueba.

```powershell
Get-FileHash .\GymFit-Manager-Setup-x64.exe -Algorithm SHA256
```

La columna `Hash` debe mostrar `15E2A54F3F6AC08BE35C5EEE05EE818338577515B54E52C745AA57AD87922B06`.

### Cómo instalarlo y desinstalarlo

1. Abre el instalador. Elige **Instalar para mí solamente** si solo vas a usar GymFit desde tu cuenta. Instalarlo para todos los usuarios pide permisos de administrador.
2. Acepta la licencia y revisa la carpeta de destino. La instalación para todos los usuarios propone `C:\Program Files\GymFit Manager`. Si prefieres otra ruta, pulsa **Examinar**.
3. Decide si quieres un acceso directo en el escritorio y pulsa **Instalar**. El asistente muestra el progreso mientras copia los archivos.
4. Deja marcada la casilla **Abrir GymFit Manager** al terminar. También puedes abrirlo desde **Inicio**. En el primer arranque salen cuatro fichas de demostración.
5. Para quitar el programa, ciérralo, busca **GymFit Manager** en **Configuración > Aplicaciones** y confirma la desinstalación.

Las fichas quedan en `%LOCALAPPDATA%\GymFit Manager\socios.xml`. De este modo, el programa puede guardar un alta sin escribir en `Program Files`. El desinstalador conserva el XML para poder recuperar las fichas si se vuelve a instalar GymFit.

Si abres el programa por primera vez y todavía no existe ese XML, la tabla carga las cuatro fichas de demostración. Al guardar un alta, GymFit crea la carpeta de datos si hace falta. Por eso, para conservar los socios de un puesto de recepción, el fichero que interesa respaldar es `socios.xml`.

### JAR ejecutable

En la práctica anterior, la pantalla de altas estaba en `principal.fxml` y el estilo, en `club.css`. Los dos archivos van dentro del JAR junto a las clases y a JavaFX 21.0.2 para Windows. El método `main` de `Launcher` abre `GymFitApp`. En el manifiesto se ve la ruta completa, `Main-Class: es.marta.gymfit.Launcher`.

El JAR de esta entrega se preparó con `javac` y `jar`. Si estás trabajando con el proyecto abierto, también está configurado Maven Shade en `pom.xml` para volver a empaquetarlo. Deja que Maven descargue las dependencias la primera vez.

```powershell
mvn clean package
java -jar target/GymFit-Manager.jar
```

En IntelliJ puedes abrir `pom.xml` como proyecto Maven y ejecutar `package` desde el panel de Maven. Para abrir directamente el JAR firmado que se entrega, usa `java -jar distribucion/GymFit-Manager.jar`.

### Firma del JAR

Al firmar hay que indicarle a `jarsigner` qué almacén de claves abrir y qué entrada usar. En los comandos de abajo, el **keystore** es el archivo PKCS12 que guarda la clave privada y el certificado, y `gymfit` es el **alias** de esa entrada. El archivo queda fuera del repositorio. La terminal pide la contraseña al ejecutar los comandos.

```powershell
New-Item -ItemType Directory -Force target/windows
keytool -genkeypair -alias gymfit -keystore ../gymfit.p12 -storetype PKCS12 -keyalg DSA -keysize 2048 -sigalg SHA256withDSA -validity 3650 -dname "CN=Marta González González, OU=Desarrollo de Interfaces, C=ES"
jarsigner -keystore ../gymfit.p12 -storetype PKCS12 -sigalg SHA256withDSA -digestalg SHA-256 -signedjar target/windows/GymFit-Manager.jar target/GymFit-Manager.jar gymfit
jarsigner -verify -verbose -certs target/windows/GymFit-Manager.jar
```

Los dos archivos de la firma están en `META-INF`. En `GYMFIT.SF` están las huellas del manifiesto, que a su vez contiene las huellas de los archivos firmados. `GYMFIT.DSA` guarda la firma del `.SF` y el certificado con la clave pública. Lleva la extensión `.DSA` por el tipo de clave.

Al revisar el JAR que va en la entrega, `jarsigner -verify -certs distribucion/GymFit-Manager.jar` devolvió `jar verified.` junto al aviso de certificado autofirmado. Esta comprobación se hace sobre el JAR. El certificado del ejercicio permite comprobar la firma del contenido y no está emitido por una autoridad de certificación de confianza.

### Launch4j e Inno Setup

Abre [`launch4j.xml`](distribucion/launch4j.xml) en Launch4j 3.50 para generar `target/windows/GymFit-Manager.exe`. En **Header** está elegido **GUI** para que arranque sin consola, y el icono es `gymfit.ico`. El lanzador busca el JAR que tiene al lado. Para Java, prueba primero la carpeta `runtime` y exige al menos la versión 17 de 64 bits.

La copia de Java que se incluye es Microsoft Build of OpenJDK 21.0.12.1. Con ese JDK activo en PowerShell, `jlink` prepara la carpeta `runtime` antes de compilar el instalador. [Notas de OpenJDK](https://learn.microsoft.com/es-es/java/openjdk/release-notes)

```powershell
jlink --add-modules java.desktop,java.logging,java.scripting,java.xml,jdk.crypto.ec,jdk.jfr,jdk.unsupported,jdk.unsupported.desktop --strip-debug --no-header-files --no-man-pages --compress zip-6 --output target/windows/runtime
```

Cuando estén juntos el EXE, el JAR firmado y `runtime` en `target/windows`, abre [`GymFit-Manager.iss`](distribucion/GymFit-Manager.iss) en Inno Setup 6.7.4. **Build > Compile** genera `target/instalador/GymFit-Manager-Setup-x64.exe`. El asistente está en español y lee [`licencia.txt`](distribucion/licencia.txt).

En la carpeta que elijas en el asistente deben aparecer `GymFit-Manager.exe`, `GymFit-Manager.jar`, `licencia.txt` y la carpeta `runtime`. Mantén juntos el lanzador, el JAR y Java en esa carpeta. Si quieres abrir el programa desde otro sitio, usa el acceso directo de Inicio o el del escritorio.

### Cómo preparar el DEB en Linux

Para hacer un DEB en Debian 12 de 64 bits, vuelve a compilar el proyecto allí. Así Maven incorpora las librerías de JavaFX para Linux. El JAR de la entrega lleva las de Windows. Si quieres firmar el JAR para Linux, se aplica el mismo procedimiento de firma.

```bash
sudo apt-get update
sudo apt-get install openjdk-17-jdk maven checkinstall libgtk-3-0
mvn clean package
```

El paquete instala el JAR en `/usr/share/gymfit-manager` y el lanzador en `/usr/bin`. Guarda primero el lanzador en `target`, junto al JAR compilado. Ejecuta `checkinstall` desde la raíz del proyecto para incluir los dos archivos y declarar Java y GTK como dependencias.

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

En Linux, las fichas quedan en `~/.local/share/GymFit Manager/socios.xml`. Quitar o purgar el paquete con APT conserva ese archivo del usuario.

### Comprobación de la distribución

La prueba se hizo el 16 de diciembre, en Windows 10 de 64 bits. En el asistente se escogió **Instalar para mí solamente**. Se cambió el destino a la carpeta temporal `GymFit-Prueba` para localizar y quitar la copia al terminar. La licencia se leyó desde el asistente y la barra avanzó mientras se copiaban los archivos. Con la casilla de abrir GymFit marcada, se llegó a la pantalla de recepción y aparecieron las cuatro fichas de demostración.

El ejecutable pasó las 39 comprobaciones con su copia de Java 21. Por ejemplo, se guardó un alta, se leyó desde el XML y se comprobó que Deshacer recupera los datos. Para repetirlas, cierra GymFit y cambia `$instalacion` si usaste otra ruta. El comando guarda las fichas de prueba y el resultado en una carpeta temporal aparte.

```powershell
$instalacion = Join-Path $env:LOCALAPPDATA 'Programs\GymFit Manager'
$prueba = New-Item -ItemType Directory -Path (Join-Path $env:TEMP ('GymFit-Verificacion-' + (Get-Date -Format 'yyyyMMdd-HHmmss')))
$datos = Join-Path $prueba.FullName 'socios.xml'
$lanzador = Join-Path $instalacion 'GymFit-Manager.exe'
$resultado = Start-Process -FilePath $lanzador -ArgumentList '--verificar', ('"--data=' + $datos + '"') -Wait -PassThru
if ($resultado.ExitCode -ne 0) { throw 'Falló la comprobación de GymFit' }
Get-Content (Join-Path $prueba.FullName 'verificacion.txt') -Encoding UTF8
```

El EXE, el JAR y `javaw.exe` de la instalación coincidían con los archivos del paquete. Después de cerrar GymFit, el desinstalador confirmó que se había eliminado el programa. También desaparecieron la carpeta de prueba y el acceso directo de Inicio.

También se ejecutó el lanzador extraído del instalador en una sesión de prueba con `JAVA_HOME` vacío y con solo las rutas de Windows en `PATH`. Las 39 comprobaciones volvieron a pasar. Así queda probado que el lanzador encuentra el Java que viene en `runtime` aunque la terminal no tenga configurado un Java externo.

Las primeras cinco capturas y la confirmación de desinstalación corresponden a la prueba del 16 de diciembre. El 17 de diciembre repetí el recorrido con el mismo instalador, en la carpeta temporal `GymFit-Prueba-Documentada`, para recoger la barra de progreso, las opciones del asistente y los archivos copiados. En esa segunda instalación también abrí el EXE instalado, probé un alta sin nombre y busqué un socio de demostración.

| Captura | Qué se ve |
|---|---|
| [Acuerdo de licencia](docs/evidencias/tema-11/01-licencia.png) | La licencia que muestra el asistente antes de instalar |
| [Carpeta de destino](docs/evidencias/tema-11/02-carpeta-de-destino.png) | La ruta temporal elegida para la prueba |
| [Instalación finalizada](docs/evidencias/tema-11/03-instalacion-finalizada.png) | La confirmación del asistente y la opción de abrir GymFit |
| [GymFit abierto](docs/evidencias/tema-11/04-gymfit-abierto.png) | La pantalla de recepción de la copia instalada con cuatro fichas de demostración |
| [Desinstalación finalizada](docs/evidencias/tema-11/05-desinstalacion-finalizada.png) | El aviso de que la desinstalación terminó correctamente |

### Detalle del asistente y comprobaciones adicionales

| Captura | Qué comprueba |
|---|---|
| [Modo de instalación](docs/evidencias/tema-11/06-modo-de-instalacion.png) | El asistente permite elegir una instalación para todos o para la cuenta actual |
| [Destino de la cuenta](docs/evidencias/tema-11/07-destino-de-la-cuenta.png) | En el modo individual se propone la carpeta `Programs` del perfil |
| [Tarea de acceso directo](docs/evidencias/tema-11/08-acceso-directo-opcional.png) | El acceso directo de escritorio se puede dejar sin marcar |
| [Resumen antes de instalar](docs/evidencias/tema-11/09-resumen-antes-de-instalar.png) | El resumen confirma la carpeta temporal antes de copiar los archivos |
| [Progreso de instalación](docs/evidencias/tema-11/10-progreso-de-instalacion.png) | El asistente está extrayendo los módulos de Java en `runtime` |
| [Archivos instalados](docs/evidencias/tema-11/13-archivos-instalados.png) | Se copiaron el ejecutable, el JAR, Java, la licencia y el desinstalador |
| [Validación de un alta](docs/evidencias/tema-11/11-validacion-en-la-copia-instalada.png) | La versión instalada pide el nombre cuando se intenta guardar un alta vacía |
| [Búsqueda de un socio](docs/evidencias/tema-11/12-busqueda-de-un-socio.png) | La búsqueda de Alberto reduce la tabla de cuatro fichas a una |
| [Confirmación de desinstalación](docs/evidencias/tema-11/14-confirmacion-de-desinstalacion.png) | Windows pregunta antes de retirar GymFit y sus componentes |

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

El [informe de los temas 6 y 7](docs/DI_T67_Gonzalez_Gonzalez_Marta.pdf) recoge el rediseño y un ejemplo simulado del mini test. La prueba real con dos participantes sigue pendiente

## Uso de IA

Para la Tarea 11 se utilizó ChatGPT como apoyo en el empaquetado, la firma del JAR, la configuración del instalador y la revisión de la documentación. Las capturas muestran la instalación, la apertura y la desinstalación realizadas con el instalador de GymFit Manager 1.0.0 en Windows 10.
