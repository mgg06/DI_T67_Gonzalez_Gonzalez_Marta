package es.marta.gymfit;

import javafx.application.Application;
import javafx.application.Platform;
import javafx.fxml.FXMLLoader;
import javafx.scene.Parent;
import javafx.scene.Scene;
import javafx.stage.Stage;
import java.nio.file.*;

public class GymFitApp extends Application {
    @Override public void start(Stage stage) throws Exception {
        FXMLLoader loader = new FXMLLoader(getClass().getResource("principal.fxml"));
        Parent root = loader.load();
        ClubController controller = loader.getController();
        Path datos = rutaDeDatos();
        controller.abrir(new Repositorio(datos));
        Scene scene = new Scene(root, 1280, 840);
        stage.setTitle("GymFit Club | Recepción"); stage.setScene(scene);
        stage.setMinWidth(1200); stage.setMinHeight(820);
        stage.setOnCloseRequest(e -> { if (!controller.permitirSalir()) e.consume(); });
        stage.show();
        if (getParameters().getUnnamed().contains("--verificar"))
            Platform.runLater(() -> Comprobacion.ejecutar(stage, root, controller, datos));
    }

    private Path rutaDeDatos() {
        String ruta = getParameters().getNamed().get("data");
        if (ruta != null) return Path.of(ruta);
        if (!Boolean.getBoolean("gymfit.instalado")) return Path.of("datos", "socios.xml");

        String carpetaLocal = System.getenv("LOCALAPPDATA");
        Path carpeta = carpetaLocal == null || carpetaLocal.isBlank()
                ? Path.of(System.getProperty("user.home"), ".local", "share")
                : Path.of(carpetaLocal);
        return carpeta.resolve("GymFit Manager").resolve("socios.xml");
    }
}
