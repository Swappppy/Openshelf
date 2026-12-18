import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_be.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('be'),
    Locale('ca'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('et'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('ro'),
    Locale('ru'),
    Locale('tr'),
    Locale('zh'),
  ];

  /// Nombre de la aplicación
  ///
  /// In es, this message translates to:
  /// **'Openshelf'**
  String get appTitle;

  /// Prefijo genérico de error
  ///
  /// In es, this message translates to:
  /// **'Error: {message}'**
  String errorPrefix(String message);

  /// Mensaje genérico de error con parámetro
  ///
  /// In es, this message translates to:
  /// **'Error: {error}'**
  String errorGeneric(String error);

  /// Error crítico al arrancar la app
  ///
  /// In es, this message translates to:
  /// **'Error al iniciar la aplicación: {error}'**
  String criticalStartError(String error);

  /// Pestaña de navegación: biblioteca
  ///
  /// In es, this message translates to:
  /// **'Biblioteca'**
  String get navLibrary;

  /// Pestaña de navegación: estanterías
  ///
  /// In es, this message translates to:
  /// **'Estanterías'**
  String get navShelves;

  /// Pestaña de navegación: estadísticas
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get navStats;

  /// Título de la pantalla de biblioteca
  ///
  /// In es, this message translates to:
  /// **'Biblioteca'**
  String get libraryTitle;

  /// Estado vacío de la biblioteca sin filtros
  ///
  /// In es, this message translates to:
  /// **'Tu biblioteca está vacía'**
  String get libraryEmpty;

  /// Pista cuando la biblioteca está vacía
  ///
  /// In es, this message translates to:
  /// **'¿Cuál será tu primer libro?'**
  String get libraryEmptyHint;

  /// Texto del botón de acción en el estado vacío de la biblioteca
  ///
  /// In es, this message translates to:
  /// **'Añadir primer libro'**
  String get libraryAddFirstBook;

  /// Sin resultados con filtros activos
  ///
  /// In es, this message translates to:
  /// **'Sin resultados'**
  String get libraryNoResults;

  /// Pista cuando no hay resultados con filtros
  ///
  /// In es, this message translates to:
  /// **'Prueba con otros filtros'**
  String get libraryNoResultsHint;

  /// Etiqueta del FAB para añadir libro
  ///
  /// In es, this message translates to:
  /// **'Añadir libro'**
  String get addBook;

  /// Título del panel de preferencias de visualización
  ///
  /// In es, this message translates to:
  /// **'Mostrar en la biblioteca'**
  String get displaySettings;

  /// Pista sobre arrastrar para reordenar campos
  ///
  /// In es, this message translates to:
  /// **'Arrastra para reordenar'**
  String get displaySettingsDragHint;

  /// Botón de ajustes en el panel de visualización
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settingsButton;

  /// Nombre del campo autor
  ///
  /// In es, this message translates to:
  /// **'Autor'**
  String get fieldAuthor;

  /// Nombre del campo editorial
  ///
  /// In es, this message translates to:
  /// **'Editorial'**
  String get fieldPublisher;

  /// Nombre del campo año de publicación
  ///
  /// In es, this message translates to:
  /// **'Año de publicación'**
  String get fieldYear;

  /// Nombre del campo valoración
  ///
  /// In es, this message translates to:
  /// **'Valoración'**
  String get fieldRating;

  /// Nombre del campo etiquetas
  ///
  /// In es, this message translates to:
  /// **'Etiquetas'**
  String get fieldTags;

  /// Nombre del campo progreso de lectura
  ///
  /// In es, this message translates to:
  /// **'Progreso de lectura'**
  String get fieldReadingProgress;

  /// Nombre del campo chip de estado
  ///
  /// In es, this message translates to:
  /// **'Chip de estado'**
  String get fieldStatusChip;

  /// Placeholder del campo de búsqueda en la biblioteca
  ///
  /// In es, this message translates to:
  /// **'Buscar por título...'**
  String get searchHint;

  /// Placeholder del filtro de autor
  ///
  /// In es, this message translates to:
  /// **'Autor'**
  String get filterAuthor;

  /// Placeholder del filtro de ISBN
  ///
  /// In es, this message translates to:
  /// **'ISBN'**
  String get filterIsbn;

  /// Placeholder del filtro de editorial
  ///
  /// In es, this message translates to:
  /// **'Editorial'**
  String get filterPublisher;

  /// Placeholder del filtro de colección
  ///
  /// In es, this message translates to:
  /// **'Colección'**
  String get filterCollection;

  /// Etiqueta de sección de sello editorial en filtros
  ///
  /// In es, this message translates to:
  /// **'Sello editorial'**
  String get filterImprintLabel;

  /// No description provided for @imprintBookCount.
  ///
  /// In es, this message translates to:
  /// **'{count} libros'**
  String imprintBookCount(int count);

  /// Etiqueta de sección de categorías en filtros
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get filterTagsLabel;

  /// Botón genérico de confirmación / cerrar
  ///
  /// In es, this message translates to:
  /// **'Hecho'**
  String get done;

  /// Mensaje genérico de carga
  ///
  /// In es, this message translates to:
  /// **'Cargando...'**
  String get loading;

  /// Mensaje de carga durante la importación
  ///
  /// In es, this message translates to:
  /// **'Importando libros, por favor espera...'**
  String get loadingImport;

  /// Mensaje de carga durante la exportación
  ///
  /// In es, this message translates to:
  /// **'Exportando libros, por favor espera...'**
  String get loadingExport;

  /// No description provided for @exportProgressData.
  ///
  /// In es, this message translates to:
  /// **'Exportando datos...'**
  String get exportProgressData;

  /// No description provided for @exportProgressMedia.
  ///
  /// In es, this message translates to:
  /// **'Preparando archivos multimedia...'**
  String get exportProgressMedia;

  /// No description provided for @exportProgressCompress.
  ///
  /// In es, this message translates to:
  /// **'Comprimiendo copia de seguridad...'**
  String get exportProgressCompress;

  /// No description provided for @exportProgressFinalize.
  ///
  /// In es, this message translates to:
  /// **'Abriendo menú de compartir...'**
  String get exportProgressFinalize;

  /// No description provided for @exportSaveSuccess.
  ///
  /// In es, this message translates to:
  /// **'Copia de seguridad guardada en {path}'**
  String exportSaveSuccess(String path);

  /// Botón genérico de cancelar
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// Botón genérico de guardar
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// Botón genérico de eliminar
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get delete;

  /// Botón genérico de crear
  ///
  /// In es, this message translates to:
  /// **'Crear'**
  String get create;

  /// Acción genérica de editar
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// Acción genérica de duplicar
  ///
  /// In es, this message translates to:
  /// **'Duplicar'**
  String get duplicate;

  /// Botón para tomar foto
  ///
  /// In es, this message translates to:
  /// **'Foto'**
  String get photo;

  /// Botón para introducir URL
  ///
  /// In es, this message translates to:
  /// **'URL'**
  String get url;

  /// Botón para descargar desde URL
  ///
  /// In es, this message translates to:
  /// **'Descargar'**
  String get download;

  /// Botón para reintentar una operación fallida
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// Acción de compartir
  ///
  /// In es, this message translates to:
  /// **'Compartir'**
  String get share;

  /// Acción de guardar en el dispositivo
  ///
  /// In es, this message translates to:
  /// **'Guardar en dispositivo'**
  String get saveToDevice;

  /// Título del modal de añadir libro
  ///
  /// In es, this message translates to:
  /// **'Añadir libro'**
  String get addBookModalTitle;

  /// Subtítulo del modal de añadir libro
  ///
  /// In es, this message translates to:
  /// **'Elige cómo quieres añadir tu libro'**
  String get addBookModalSubtitle;

  /// Opción de añadir libro manualmente
  ///
  /// In es, this message translates to:
  /// **'Añadir manualmente'**
  String get addManually;

  /// Subtítulo de la opción de añadir manualmente
  ///
  /// In es, this message translates to:
  /// **'Rellena los datos tú mismo'**
  String get addManuallySubtitle;

  /// Opción de buscar libro en internet
  ///
  /// In es, this message translates to:
  /// **'Buscar libro'**
  String get searchBook;

  /// Subtítulo de la opción de buscar libro
  ///
  /// In es, this message translates to:
  /// **'Por título, autor o ISBN'**
  String get searchBookSubtitle;

  /// Opción de escanear código de barras
  ///
  /// In es, this message translates to:
  /// **'Escanear código de barras'**
  String get scanBarcode;

  /// Subtítulo de la opción de escanear código de barras
  ///
  /// In es, this message translates to:
  /// **'Apunta la cámara al ISBN'**
  String get scanBarcodeSubtitle;

  /// Opción de escanear ISBN mediante texto
  ///
  /// In es, this message translates to:
  /// **'Escanear número ISBN'**
  String get scanIsbnText;

  /// Subtítulo de la opción de escanear ISBN mediante texto
  ///
  /// In es, this message translates to:
  /// **'Apunta al número impreso'**
  String get scanIsbnTextSubtitle;

  /// Instrucción para tocar un ISBN detectado
  ///
  /// In es, this message translates to:
  /// **'Toca un ISBN para seleccionarlo'**
  String get scanIsbnSelect;

  /// Instrucción de mantener la cámara quieta para OCR
  ///
  /// In es, this message translates to:
  /// **'Mantén la imagen unos segundos...'**
  String get scanOcrHoldMessage;

  /// Mensaje de falta de permiso de cámara
  ///
  /// In es, this message translates to:
  /// **'Se requiere permiso de cámara para escanear códigos'**
  String get scanBarcodePermission;

  /// Opción de escanear en lote
  ///
  /// In es, this message translates to:
  /// **'Escanear en lote'**
  String get scanBatch;

  /// Subtítulo de la opción de escanear en lote
  ///
  /// In es, this message translates to:
  /// **'Escanea varios libros seguidos'**
  String get scanBatchSubtitle;

  /// Título del historial de búsquedas y escaneos
  ///
  /// In es, this message translates to:
  /// **'Historial de búsquedas y escaneos'**
  String get searchHistoryTitle;

  /// Subtítulo del historial de búsquedas y escaneos
  ///
  /// In es, this message translates to:
  /// **'Ver búsquedas pasadas y escaneos fallidos u offline'**
  String get searchHistorySubtitle;

  /// Mensaje cuando el historial está vacío
  ///
  /// In es, this message translates to:
  /// **'No hay historial de búsquedas o escaneos aún'**
  String get searchHistoryEmpty;

  /// Acción para borrar el historial
  ///
  /// In es, this message translates to:
  /// **'Borrar historial'**
  String get searchHistoryClear;

  /// Etiqueta para tipo de escaneo de código de barras
  ///
  /// In es, this message translates to:
  /// **'Escaneo de código de barras'**
  String get searchHistoryTypeBarcode;

  /// Etiqueta para tipo de escaneo en lote
  ///
  /// In es, this message translates to:
  /// **'Escaneo en lote'**
  String get searchHistoryTypeBatch;

  /// Etiqueta para tipo de búsqueda de texto
  ///
  /// In es, this message translates to:
  /// **'Búsqueda de texto'**
  String get searchHistoryTypeText;

  /// Estado éxito en el historial
  ///
  /// In es, this message translates to:
  /// **'ÉXITO'**
  String get searchHistoryStatusSuccess;

  /// Estado fallido en el historial
  ///
  /// In es, this message translates to:
  /// **'FALLIDO'**
  String get searchHistoryStatusFailed;

  /// Estado pendiente en el historial
  ///
  /// In es, this message translates to:
  /// **'PENDIENTE'**
  String get searchHistoryStatusPending;

  /// Aviso de guardado en el historial
  ///
  /// In es, this message translates to:
  /// **'Guardado en el historial'**
  String get searchHistorySaved;

  /// Etiqueta del modo escáner: código de barras
  ///
  /// In es, this message translates to:
  /// **'Código de barras'**
  String get scanModeBarcode;

  /// Etiqueta del modo escáner: número ISBN / texto
  ///
  /// In es, this message translates to:
  /// **'Número ISBN'**
  String get scanModeIsbn;

  /// Título del formulario al crear libro
  ///
  /// In es, this message translates to:
  /// **'Nuevo libro'**
  String get bookFormNewTitle;

  /// Título del formulario al editar libro
  ///
  /// In es, this message translates to:
  /// **'Editar libro'**
  String get bookFormEditTitle;

  /// Nombre de la pestaña principal del formulario/detalle
  ///
  /// In es, this message translates to:
  /// **'Principal'**
  String get tabMain;

  /// Nombre de la pestaña de detalles del formulario/detalle
  ///
  /// In es, this message translates to:
  /// **'Detalles'**
  String get tabDetails;

  /// Nombre del campo título del libro
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get fieldTitle;

  /// Nombre del campo subtítulo
  ///
  /// In es, this message translates to:
  /// **'Subtítulo'**
  String get fieldSubtitle;

  /// Nombre del campo sinopsis/descripción
  ///
  /// In es, this message translates to:
  /// **'Sinopsis'**
  String get fieldDescription;

  /// Nombre del campo ISBN
  ///
  /// In es, this message translates to:
  /// **'ISBN'**
  String get fieldIsbn;

  /// Nombre del campo idioma
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get fieldLanguage;

  /// Interruptor para campos de traducción
  ///
  /// In es, this message translates to:
  /// **'¿Es una traducción?'**
  String get fieldIsTranslation;

  /// Nombre del campo título original
  ///
  /// In es, this message translates to:
  /// **'Título original'**
  String get fieldOriginalTitle;

  /// Nombre del campo idioma original
  ///
  /// In es, this message translates to:
  /// **'Idioma original'**
  String get fieldOriginalLanguage;

  /// Nombre del campo traductor
  ///
  /// In es, this message translates to:
  /// **'Traductor'**
  String get fieldTranslator;

  /// Nombre del campo lecturas
  ///
  /// In es, this message translates to:
  /// **'Lecturas'**
  String get fieldReads;

  /// Nombre del campo copias
  ///
  /// In es, this message translates to:
  /// **'Copias'**
  String get fieldCopies;

  /// Nombre del campo de páginas totales
  ///
  /// In es, this message translates to:
  /// **'Páginas totales'**
  String get fieldTotalPages;

  /// Nombre del campo de libros totales
  ///
  /// In es, this message translates to:
  /// **'Libros totales'**
  String get fieldTotalBooks;

  /// Nombre del campo de página actual
  ///
  /// In es, this message translates to:
  /// **'Página actual'**
  String get fieldCurrentPage;

  /// Nombre del campo de notas
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get fieldNotes;

  /// Nombre del campo de colección
  ///
  /// In es, this message translates to:
  /// **'Colección / Serie'**
  String get fieldCollection;

  /// Nombre del campo de número en la colección
  ///
  /// In es, this message translates to:
  /// **'Número en la colección'**
  String get fieldCollectionNumber;

  /// Encabezado de sección de información básica
  ///
  /// In es, this message translates to:
  /// **'Información básica'**
  String get sectionBasicInfo;

  /// Encabezado de sección de categorías
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get sectionCategories;

  /// Encabezado de sección de estado de lectura
  ///
  /// In es, this message translates to:
  /// **'Estado de lectura'**
  String get sectionReadingStatus;

  /// Encabezado de sección de formato
  ///
  /// In es, this message translates to:
  /// **'Formato'**
  String get sectionFormat;

  /// Encabezado de sección de valoración
  ///
  /// In es, this message translates to:
  /// **'Valoración'**
  String get sectionRating;

  /// Encabezado de sección de sello editorial
  ///
  /// In es, this message translates to:
  /// **'Sello editorial'**
  String get sectionImprint;

  /// Botón de portada: hacer foto
  ///
  /// In es, this message translates to:
  /// **'Foto'**
  String get coverPickPhoto;

  /// Botón de portada: URL
  ///
  /// In es, this message translates to:
  /// **'URL'**
  String get coverPickUrl;

  /// Botón de portada: buscar en internet
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get coverSearch;

  /// Título del diálogo de URL de portada
  ///
  /// In es, this message translates to:
  /// **'URL de la portada'**
  String get coverUrlDialogTitle;

  /// Placeholder del campo de URL de portada
  ///
  /// In es, this message translates to:
  /// **'https://ejemplo.com/portada.jpg'**
  String get coverUrlHint;

  /// Error al descargar portada desde URL
  ///
  /// In es, this message translates to:
  /// **'No se pudo descargar la imagen'**
  String get coverDownloadError;

  /// Error cuando falla el procesamiento de la imagen
  ///
  /// In es, this message translates to:
  /// **'No se pudo procesar la imagen'**
  String get imageProcessError;

  /// Texto mostrado en el diálogo mientras se procesa la imagen
  ///
  /// In es, this message translates to:
  /// **'Procesando imagen...'**
  String get imageProcessing;

  /// Texto mostrado mientras se prepara la imagen para recortar
  ///
  /// In es, this message translates to:
  /// **'Preparando imagen...'**
  String get imagePreparing;

  /// Texto mostrado mientras se comprime la imagen
  ///
  /// In es, this message translates to:
  /// **'Optimizando imagen...'**
  String get imageOptimizing;

  /// Título de la pantalla de recorte de portada
  ///
  /// In es, this message translates to:
  /// **'Recortar portada'**
  String get cropCoverTitle;

  /// Título de la pantalla de recorte de sello
  ///
  /// In es, this message translates to:
  /// **'Recortar sello'**
  String get cropImprintTitle;

  /// Placeholder del campo de búsqueda/creación de etiquetas
  ///
  /// In es, this message translates to:
  /// **'Buscar o crear categoría'**
  String get tagSearchOrCreate;

  /// Pista sobre cómo crear etiquetas
  ///
  /// In es, this message translates to:
  /// **'Escribe y pulsa Enter para añadir o crear'**
  String get tagCreateHint;

  /// Estado vacío de categorías en el picker
  ///
  /// In es, this message translates to:
  /// **'No hay categorías creadas todavía'**
  String get tagNoCategories;

  /// Placeholder del campo de búsqueda de sello
  ///
  /// In es, this message translates to:
  /// **'Buscar sello editorial'**
  String get imprintSearch;

  /// Mensaje de validación para campos obligatorios
  ///
  /// In es, this message translates to:
  /// **'Campo obligatorio'**
  String get requiredField;

  /// Estado: quiero leer
  ///
  /// In es, this message translates to:
  /// **'Por leer'**
  String get statusWantToRead;

  /// Estado: leyendo
  ///
  /// In es, this message translates to:
  /// **'Leyendo'**
  String get statusReading;

  /// Estado: leído
  ///
  /// In es, this message translates to:
  /// **'Leído'**
  String get statusRead;

  /// Estado: abandonado
  ///
  /// In es, this message translates to:
  /// **'Abandonado'**
  String get statusAbandoned;

  /// Estado: pausado
  ///
  /// In es, this message translates to:
  /// **'Pausado'**
  String get statusPaused;

  /// Tenencia: comprado
  ///
  /// In es, this message translates to:
  /// **'Comprado'**
  String get ownershipStatusBought;

  /// Tenencia: regalado
  ///
  /// In es, this message translates to:
  /// **'Regalado'**
  String get ownershipStatusGifted;

  /// Tenencia: prestado
  ///
  /// In es, this message translates to:
  /// **'Prestado'**
  String get ownershipStatusBorrowed;

  /// Tenencia: devuelto
  ///
  /// In es, this message translates to:
  /// **'Devuelto'**
  String get ownershipStatusReturned;

  /// Tenencia: vendido
  ///
  /// In es, this message translates to:
  /// **'Vendido'**
  String get ownershipStatusSold;

  /// Tenencia: otro
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get ownershipStatusOther;

  /// Formato: tapa blanda
  ///
  /// In es, this message translates to:
  /// **'Tapa blanda'**
  String get formatPaperback;

  /// Formato: tapa dura
  ///
  /// In es, this message translates to:
  /// **'Tapa dura'**
  String get formatHardcover;

  /// Formato: piel
  ///
  /// In es, this message translates to:
  /// **'Piel'**
  String get formatLeatherbound;

  /// Formato: rústica
  ///
  /// In es, this message translates to:
  /// **'Rústica'**
  String get formatRustic;

  /// Formato: digital
  ///
  /// In es, this message translates to:
  /// **'Digital'**
  String get formatDigital;

  /// Formato: otro
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get formatOther;

  /// Mensaje cuando no se encuentra el libro
  ///
  /// In es, this message translates to:
  /// **'Libro no encontrado'**
  String get bookDetailNotFound;

  /// Título del picker de página actual
  ///
  /// In es, this message translates to:
  /// **'Página actual'**
  String get bookDetailPagePickerTitle;

  /// Título de la sección de notas personales
  ///
  /// In es, this message translates to:
  /// **'Notas personales'**
  String get bookDetailNotesTitle;

  /// Placeholder del campo de notas
  ///
  /// In es, this message translates to:
  /// **'Escribe tus notas aquí...'**
  String get bookDetailNotesHint;

  /// Texto cuando no hay notas
  ///
  /// In es, this message translates to:
  /// **'Toca para añadir notas...'**
  String get bookDetailNotesEmpty;

  /// Título del diálogo de eliminar libro
  ///
  /// In es, this message translates to:
  /// **'Eliminar libro'**
  String get bookDetailDeleteTitle;

  /// Confirmación de eliminar libro
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{title}\"? Esta acción no se puede deshacer.'**
  String bookDetailDeleteConfirm(String title);

  /// Título del diálogo de duplicar libro
  ///
  /// In es, this message translates to:
  /// **'Duplicar libro'**
  String get bookDetailDuplicateTitle;

  /// Confirmación de duplicar libro
  ///
  /// In es, this message translates to:
  /// **'¿Quieres crear una copia exacta de \"{title}\"?'**
  String bookDetailDuplicateConfirm(String title);

  /// No description provided for @bookDetailNewReadingWholeBook.
  ///
  /// In es, this message translates to:
  /// **'Todo el libro'**
  String get bookDetailNewReadingWholeBook;

  /// No description provided for @bookDetailNewReadingWholeBookDescription.
  ///
  /// In es, this message translates to:
  /// **'Se registrará una relectura completa a partir de hoy.'**
  String get bookDetailNewReadingWholeBookDescription;

  /// No description provided for @bookDetailNewReadingSections.
  ///
  /// In es, this message translates to:
  /// **'Secciones'**
  String get bookDetailNewReadingSections;

  /// No description provided for @bookDetailNewReadingSectionsCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 sección} other{{count} secciones}}'**
  String bookDetailNewReadingSectionsCount(int count);

  /// No description provided for @bookDetailNewReadingReadCount.
  ///
  /// In es, this message translates to:
  /// **'Leída {count}x'**
  String bookDetailNewReadingReadCount(Object count);

  /// No description provided for @bookDetailNewReadingSelectSections.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar secciones para releer'**
  String get bookDetailNewReadingSelectSections;

  /// No description provided for @bookDetailStartNewReadingPrompt.
  ///
  /// In es, this message translates to:
  /// **'¿Quieres empezar una nueva lectura?'**
  String get bookDetailStartNewReadingPrompt;

  /// No description provided for @bookDetailStartNewReadingTitle.
  ///
  /// In es, this message translates to:
  /// **'Nueva lectura'**
  String get bookDetailStartNewReadingTitle;

  /// No description provided for @bookDetailStartNewReadingButton.
  ///
  /// In es, this message translates to:
  /// **'Empezar nueva lectura'**
  String get bookDetailStartNewReadingButton;

  /// No description provided for @selectAll.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar todo'**
  String get selectAll;

  /// No description provided for @bookDetailDeleteReadPrompt.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar la última lectura en curso? Se perderán las fechas de esta sesión.'**
  String get bookDetailDeleteReadPrompt;

  /// No description provided for @bookDetailReadHistoryTitle.
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL DE LECTURAS'**
  String get bookDetailReadHistoryTitle;

  /// No description provided for @bookDetailReadOngoing.
  ///
  /// In es, this message translates to:
  /// **'en curso'**
  String get bookDetailReadOngoing;

  /// No description provided for @bookDetailReadNumber.
  ///
  /// In es, this message translates to:
  /// **'Lectura {number}'**
  String bookDetailReadNumber(int number);

  /// No description provided for @bookDetailReadEditDialogTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar lectura {number}'**
  String bookDetailReadEditDialogTitle(Object number);

  /// No description provided for @bookDetailReadDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar esta entrada del historial?'**
  String get bookDetailReadDeleteConfirm;

  /// No description provided for @bookDetailReadNumberLabel.
  ///
  /// In es, this message translates to:
  /// **'Número de lectura'**
  String get bookDetailReadNumberLabel;

  /// Etiqueta de sección de páginas en detalle
  ///
  /// In es, this message translates to:
  /// **'PÁGINAS'**
  String get bookDetailFieldPages;

  /// Etiqueta de sección de categorías en detalle
  ///
  /// In es, this message translates to:
  /// **'CATEGORÍAS'**
  String get bookDetailFieldCategories;

  /// Etiqueta del campo formato en detalle
  ///
  /// In es, this message translates to:
  /// **'Formato'**
  String get bookDetailFieldFormat;

  /// Etiqueta de sección de valoración en detalle
  ///
  /// In es, this message translates to:
  /// **'VALORACIÓN'**
  String get bookDetailFieldRating;

  /// Etiqueta de sección de sello editorial en detalle
  ///
  /// In es, this message translates to:
  /// **'SELLO EDITORIAL'**
  String get bookDetailFieldImprintSection;

  /// Etiqueta de sección de notas personales en detalle
  ///
  /// In es, this message translates to:
  /// **'NOTAS PERSONALES'**
  String get bookDetailFieldPersonalNotes;

  /// Etiqueta del campo de fecha de adición
  ///
  /// In es, this message translates to:
  /// **'Añadido'**
  String get bookDetailFieldAdded;

  /// Etiqueta del campo de inicio de lectura
  ///
  /// In es, this message translates to:
  /// **'Inicio lectura'**
  String get bookDetailFieldStarted;

  /// Etiqueta del campo de fin de lectura
  ///
  /// In es, this message translates to:
  /// **'Fin lectura'**
  String get bookDetailFieldFinished;

  /// Etiqueta del campo de estado de propiedad
  ///
  /// In es, this message translates to:
  /// **'Estado de propiedad'**
  String get fieldOwnershipStatus;

  /// Título de la sección de historial de propiedad
  ///
  /// In es, this message translates to:
  /// **'HISTORIAL DE PROPIEDAD'**
  String get ownershipHistoryTitle;

  /// Mensaje de registro de propiedad vacío
  ///
  /// In es, this message translates to:
  /// **'No hay eventos de propiedad registrados.'**
  String get ownershipLogEmpty;

  /// Persona en evento de propiedad
  ///
  /// In es, this message translates to:
  /// **'Persona / Quién'**
  String get ownershipEventPerson;

  /// Fecha del evento de propiedad
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get ownershipEventDate;

  /// Notas para el evento de propiedad
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get ownershipEventNotes;

  /// Progreso de lectura en formato páginas
  ///
  /// In es, this message translates to:
  /// **'{current} / {total} págs · {percent}%'**
  String pageProgress(String current, String total, String percent);

  /// Progreso de lectura corto
  ///
  /// In es, this message translates to:
  /// **'{current} / {total}'**
  String pageProgressShort(String current, String total);

  /// Número de páginas con sufijo
  ///
  /// In es, this message translates to:
  /// **'{count} págs.'**
  String pageSuffix(int count);

  /// Etiqueta genérica de páginas
  ///
  /// In es, this message translates to:
  /// **'páginas'**
  String get pagesLabel;

  /// Título de la pantalla de estanterías
  ///
  /// In es, this message translates to:
  /// **'Estanterías'**
  String get shelvesTitle;

  /// Encabezado de sección por estado
  ///
  /// In es, this message translates to:
  /// **'Por estado'**
  String get shelvesSectionByStatus;

  /// Encabezado de sección de estanterías personalizadas
  ///
  /// In es, this message translates to:
  /// **'Estanterías'**
  String get shelvesSectionMine;

  /// Encabezado de sección de gestión
  ///
  /// In es, this message translates to:
  /// **'Gestión'**
  String get shelvesSectionManagement;

  /// Estantería de todos los libros
  ///
  /// In es, this message translates to:
  /// **'Todos los libros'**
  String get shelfAllBooks;

  /// Estantería de libros en lectura
  ///
  /// In es, this message translates to:
  /// **'Leyendo'**
  String get shelfReading;

  /// Estantería de libros leídos
  ///
  /// In es, this message translates to:
  /// **'Leídos'**
  String get shelfRead;

  /// Etiqueta de progreso de libros leídos
  ///
  /// In es, this message translates to:
  /// **'{readCount} / {totalCount} libros leídos'**
  String booksReadProgress(int readCount, int totalCount);

  /// Estantería de libros por leer
  ///
  /// In es, this message translates to:
  /// **'Por leer'**
  String get shelfWantToRead;

  /// Estantería de libros abandonados
  ///
  /// In es, this message translates to:
  /// **'Abandonados'**
  String get shelfAbandoned;

  /// Estantería de libros pausados
  ///
  /// In es, this message translates to:
  /// **'Pausados'**
  String get shelfPaused;

  /// Tooltip del botón de nueva estantería
  ///
  /// In es, this message translates to:
  /// **'Nueva estantería'**
  String get shelfNewTooltip;

  /// Estado vacío de estanterías personalizadas
  ///
  /// In es, this message translates to:
  /// **'No tienes estanterías personalizadas'**
  String get shelfEmpty;

  /// Subtítulo del estado vacío de estanterías
  ///
  /// In es, this message translates to:
  /// **'Organiza tus lecturas como quieras'**
  String get shelfEmptySubtitle;

  /// Texto del botón de acción en el estado vacío de las estanterías
  ///
  /// In es, this message translates to:
  /// **'Crear estantería'**
  String get shelvesAddFirstShelf;

  /// Estado vacío de libros en una estantería
  ///
  /// In es, this message translates to:
  /// **'Esta estantería está vacía'**
  String get shelfBooksEmpty;

  /// Sugerencia para estantería vacía
  ///
  /// In es, this message translates to:
  /// **'Los libros que coincidan con sus filtros aparecerán aquí.'**
  String get shelfBooksEmptyHint;

  /// Estado vacío de libros por estado
  ///
  /// In es, this message translates to:
  /// **'No hay libros aquí'**
  String get shelfStatusBooksEmpty;

  /// Título del formulario de nueva estantería
  ///
  /// In es, this message translates to:
  /// **'Nueva estantería'**
  String get shelfFormNew;

  /// Título del formulario de editar estantería
  ///
  /// In es, this message translates to:
  /// **'Editar estantería'**
  String get shelfFormEdit;

  /// Label del campo nombre de estantería
  ///
  /// In es, this message translates to:
  /// **'Nombre de la estantería'**
  String get shelfFormNameLabel;

  /// Label del campo nombre de colección
  ///
  /// In es, this message translates to:
  /// **'Nombre de la colección'**
  String get collectionNameLabel;

  /// Sección de estado en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Estado de lectura'**
  String get shelfFormSectionStatus;

  /// Sección de título en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get shelfFormSectionTitle;

  /// Sección de autor en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Autor'**
  String get shelfFormSectionAuthor;

  /// Sección de editorial en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Editorial'**
  String get shelfFormSectionPublisher;

  /// Sección de ISBN en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'ISBN'**
  String get shelfFormSectionIsbn;

  /// Sección de colección en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Colección'**
  String get shelfFormSectionCollection;

  /// Sección de categorías en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get shelfFormSectionCategories;

  /// Sección de sello en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Sello editorial'**
  String get shelfFormSectionImprint;

  /// Placeholder del filtro de título en estantería
  ///
  /// In es, this message translates to:
  /// **'Buscar en título'**
  String get shelfFormHintTitle;

  /// Placeholder del filtro de autor en estantería
  ///
  /// In es, this message translates to:
  /// **'Nombre del autor'**
  String get shelfFormHintAuthor;

  /// Placeholder del filtro de editorial en estantería
  ///
  /// In es, this message translates to:
  /// **'Nombre de la editorial'**
  String get shelfFormHintPublisher;

  /// Placeholder del filtro de ISBN en estantería
  ///
  /// In es, this message translates to:
  /// **'ISBN'**
  String get shelfFormHintIsbn;

  /// Placeholder del filtro de colección en estantería
  ///
  /// In es, this message translates to:
  /// **'Nombre de la colección'**
  String get shelfFormHintCollection;

  /// Opción de estado: cualquiera en formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'Cualquiera'**
  String get shelfFormStatusAny;

  /// Opción de menú: editar estantería
  ///
  /// In es, this message translates to:
  /// **'Editar estantería'**
  String get shelfOptionEdit;

  /// Opción de menú: eliminar estantería
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get shelfOptionDelete;

  /// Etiqueta de estado: leyendo en subtítulo de estantería
  ///
  /// In es, this message translates to:
  /// **'Leyendo'**
  String get shelfStatusLabelReading;

  /// Etiqueta de estado: leídos en subtítulo de estantería
  ///
  /// In es, this message translates to:
  /// **'Leídos'**
  String get shelfStatusLabelRead;

  /// Etiqueta de estado: por leer en subtítulo de estantería
  ///
  /// In es, this message translates to:
  /// **'Por leer'**
  String get shelfStatusLabelWantToRead;

  /// Etiqueta de estado: abandonados en subtítulo de estantería
  ///
  /// In es, this message translates to:
  /// **'Abandonados'**
  String get shelfStatusLabelAbandoned;

  /// Etiqueta de estado: pausados en subtítulo de estantería
  ///
  /// In es, this message translates to:
  /// **'Pausados'**
  String get shelfStatusLabelPaused;

  /// Sección de gestión: categorías
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get managementCategories;

  /// Número de libros en una categoría
  ///
  /// In es, this message translates to:
  /// **'Nº de libros'**
  String get managementCategoryCount;

  /// Sección de gestión: sellos editoriales
  ///
  /// In es, this message translates to:
  /// **'Sellos'**
  String get managementImprints;

  /// Sección de gestión: colecciones
  ///
  /// In es, this message translates to:
  /// **'Colecciones'**
  String get managementCollections;

  /// No description provided for @managementCategoryCloudCurve.
  ///
  /// In es, this message translates to:
  /// **'Curva algorítmica (Libros)'**
  String get managementCategoryCloudCurve;

  /// Estado vacío de categorías
  ///
  /// In es, this message translates to:
  /// **'No hay categorías todavía'**
  String get tagNone;

  /// Subtítulo del estado vacío de categorías
  ///
  /// In es, this message translates to:
  /// **'Las categorías te ayudan a encontrar libros y a construir un mapa mental de tu biblioteca'**
  String get tagNoneSubtitle;

  /// Texto del botón de acción en el estado vacío de las categorías
  ///
  /// In es, this message translates to:
  /// **'Nueva categoría'**
  String get categoriesAddFirst;

  /// Botón de nueva categoría
  ///
  /// In es, this message translates to:
  /// **'Nueva categoría'**
  String get tagNew;

  /// Título del diálogo de nueva categoría
  ///
  /// In es, this message translates to:
  /// **'Nueva categoría'**
  String get tagNewDialogTitle;

  /// Label del campo nombre de categoría
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get tagNameLabel;

  /// Label de selección de color de categoría
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get tagColorLabel;

  /// Título del diálogo de eliminar categoría
  ///
  /// In es, this message translates to:
  /// **'Eliminar categoría'**
  String get tagDeleteTitle;

  /// Confirmación de eliminar categoría
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{name}\"?'**
  String tagDeleteConfirm(String name);

  /// Estado vacío de sellos editoriales
  ///
  /// In es, this message translates to:
  /// **'No hay sellos todavía'**
  String get imprintNone;

  /// Subtítulo del estado vacío de sellos
  ///
  /// In es, this message translates to:
  /// **'Agrupa tus libros por editoriales o sus sellos'**
  String get imprintNoneSubtitle;

  /// Texto del botón de acción en el estado vacío de los sellos
  ///
  /// In es, this message translates to:
  /// **'Añadir sello'**
  String get imprintsAddFirst;

  /// Botón de nuevo sello
  ///
  /// In es, this message translates to:
  /// **'Nuevo sello'**
  String get imprintNew;

  /// Título del diálogo de nuevo sello
  ///
  /// In es, this message translates to:
  /// **'Nuevo sello editorial'**
  String get imprintNewDialogTitle;

  /// Título del diálogo de editar sello
  ///
  /// In es, this message translates to:
  /// **'Editar sello'**
  String get imprintEditDialogTitle;

  /// Label del campo nombre de sello
  ///
  /// In es, this message translates to:
  /// **'Nombre del sello'**
  String get imprintNameLabel;

  /// Pista para añadir imagen a sello
  ///
  /// In es, this message translates to:
  /// **'Pulsa para añadir imagen'**
  String get imprintAddImageHint;

  /// Pista para cambiar imagen de sello
  ///
  /// In es, this message translates to:
  /// **'Pulsa para cambiar imagen'**
  String get imprintChangeImageHint;

  /// Título del diálogo de URL de imagen de sello
  ///
  /// In es, this message translates to:
  /// **'URL de la imagen'**
  String get imprintUrlDialogTitle;

  /// Placeholder de URL de imagen de sello
  ///
  /// In es, this message translates to:
  /// **'https://ejemplo.com/sello.jpg'**
  String get imprintUrlHint;

  /// Título del diálogo de eliminar sello
  ///
  /// In es, this message translates to:
  /// **'Eliminar sello'**
  String get imprintDeleteTitle;

  /// Confirmación de eliminar sello
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{name}\"?'**
  String imprintDeleteConfirm(String name);

  /// Estado vacío de sellos en el formulario de estantería
  ///
  /// In es, this message translates to:
  /// **'No hay sellos creados'**
  String get imprintNoImprints;

  /// Estado vacío de colecciones
  ///
  /// In es, this message translates to:
  /// **'No hay colecciones todavía'**
  String get collectionNone;

  /// Subtítulo del estado vacío de colecciones
  ///
  /// In es, this message translates to:
  /// **'Crea colecciones y organiza tus libros'**
  String get collectionNoneSubtitle;

  /// Texto del botón de acción en el estado vacío de las colecciones
  ///
  /// In es, this message translates to:
  /// **'Nueva colección'**
  String get collectionsAddFirst;

  /// Título del diálogo de eliminar colección
  ///
  /// In es, this message translates to:
  /// **'Eliminar colección'**
  String get collectionDeleteTitle;

  /// Confirmación de eliminar colección
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar \"{name}\"?'**
  String collectionDeleteConfirm(String name);

  /// No description provided for @onboardingWelcomeTitle.
  ///
  /// In es, this message translates to:
  /// **'Bienvenido a Openshelf'**
  String get onboardingWelcomeTitle;

  /// No description provided for @onboardingWelcomeSub.
  ///
  /// In es, this message translates to:
  /// **'Tu biblioteca personal, reimaginada'**
  String get onboardingWelcomeSub;

  /// No description provided for @onboardingOrganizeTitle.
  ///
  /// In es, this message translates to:
  /// **'Organiza tu mundo'**
  String get onboardingOrganizeTitle;

  /// No description provided for @onboardingOrganizeSub.
  ///
  /// In es, this message translates to:
  /// **'Crea estanterías inteligentes y colecciones temáticas'**
  String get onboardingOrganizeSub;

  /// No description provided for @onboardingProgressTitle.
  ///
  /// In es, this message translates to:
  /// **'Sigue tu progreso'**
  String get onboardingProgressTitle;

  /// No description provided for @onboardingProgressSub.
  ///
  /// In es, this message translates to:
  /// **'Metas de lectura y estadísticas detalladas'**
  String get onboardingProgressSub;

  /// No description provided for @onboardingAddTitle.
  ///
  /// In es, this message translates to:
  /// **'Añade al instante'**
  String get onboardingAddTitle;

  /// No description provided for @onboardingAddSub.
  ///
  /// In es, this message translates to:
  /// **'Escanea códigos de barras o busca en la nube'**
  String get onboardingAddSub;

  /// No description provided for @onboardingNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In es, this message translates to:
  /// **'Empezar ahora'**
  String get onboardingStart;

  /// No description provided for @settingsApplyIcon.
  ///
  /// In es, this message translates to:
  /// **'Aplicar cambio de icono'**
  String get settingsApplyIcon;

  /// No description provided for @settingsDynamicIcon.
  ///
  /// In es, this message translates to:
  /// **'Icono de la app dinámico'**
  String get settingsDynamicIcon;

  /// No description provided for @settingsDynamicIconSub.
  ///
  /// In es, this message translates to:
  /// **'Cambia el icono de la pantalla de inicio para que coincida con el color elegido (La app se reiniciará)'**
  String get settingsDynamicIconSub;

  /// No description provided for @settingsLibraryColumns.
  ///
  /// In es, this message translates to:
  /// **'Columnas en la biblioteca'**
  String get settingsLibraryColumns;

  /// No description provided for @settingsLibraryColumnsSub.
  ///
  /// In es, this message translates to:
  /// **'Ajusta el número de libros por fila en la vista de cuadrícula'**
  String get settingsLibraryColumnsSub;

  /// Título de la pantalla de ajustes
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settingsTitle;

  /// Sección de apariencia en ajustes
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get settingsSectionAppearance;

  /// Etiqueta del selector de idioma
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get settingsLanguage;

  /// Opción de idioma: sistema
  ///
  /// In es, this message translates to:
  /// **'Sistema (automático)'**
  String get settingsLanguageSystem;

  /// Opción de idioma: español
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get settingsLanguageSpanish;

  /// Opción de idioma: inglés
  ///
  /// In es, this message translates to:
  /// **'Inglés'**
  String get settingsLanguageEnglish;

  /// Opción de idioma: francés
  ///
  /// In es, this message translates to:
  /// **'Francés'**
  String get settingsLanguageFrench;

  /// Opción de idioma: italiano
  ///
  /// In es, this message translates to:
  /// **'Italiano'**
  String get settingsLanguageItalian;

  /// Opción de idioma: catalán
  ///
  /// In es, this message translates to:
  /// **'Catalán'**
  String get settingsLanguageCatalan;

  /// Opción de idioma: portugués
  ///
  /// In es, this message translates to:
  /// **'Portugués (Portugal)'**
  String get settingsLanguagePortuguese;

  /// Opción de idioma: portugués brasileño
  ///
  /// In es, this message translates to:
  /// **'Portugués (Brasil)'**
  String get settingsLanguagePortugueseBR;

  /// Opción de idioma: ruso
  ///
  /// In es, this message translates to:
  /// **'Ruso'**
  String get settingsLanguageRussian;

  /// Etiqueta de selector de modo de tema
  ///
  /// In es, this message translates to:
  /// **'Modo de tema'**
  String get settingsThemeMode;

  /// Opción de tema claro
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get settingsThemeLight;

  /// Opción de tema según sistema
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get settingsThemeSystem;

  /// Opción de tema oscuro
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get settingsThemeDark;

  /// Etiqueta del selector de color de acento
  ///
  /// In es, this message translates to:
  /// **'Color de acento'**
  String get settingsAccentColor;

  /// Pista del selector de color de acento
  ///
  /// In es, this message translates to:
  /// **'Toca un color para aplicarlo'**
  String get settingsAccentColorHint;

  /// Sección de almacenamiento en ajustes
  ///
  /// In es, this message translates to:
  /// **'Almacenamiento'**
  String get settingsSectionStorage;

  /// Etiqueta de la carpeta de portadas
  ///
  /// In es, this message translates to:
  /// **'Carpeta de portadas'**
  String get settingsCoversFolder;

  /// Etiqueta de la base de datos
  ///
  /// In es, this message translates to:
  /// **'Base de datos'**
  String get settingsDatabase;

  /// Texto cuando se usa el directorio por defecto
  ///
  /// In es, this message translates to:
  /// **'Directorio por defecto'**
  String get settingsDefaultDir;

  /// Título del diálogo de mover base de datos
  ///
  /// In es, this message translates to:
  /// **'Mover base de datos'**
  String get settingsDbMoveTitle;

  /// Contenido del diálogo de mover base de datos
  ///
  /// In es, this message translates to:
  /// **'Mover la base de datos requiere reiniciar la app. Los datos se copiarán al nuevo directorio. ¿Continuar?'**
  String get settingsDbMoveContent;

  /// Confirmación de mover base de datos
  ///
  /// In es, this message translates to:
  /// **'Mover y reiniciar'**
  String get settingsDbMoveConfirm;

  /// Sección de búsqueda en ajustes
  ///
  /// In es, this message translates to:
  /// **'Búsqueda de libros'**
  String get settingsSectionSearch;

  /// Etiqueta del selector de servidor de búsqueda
  ///
  /// In es, this message translates to:
  /// **'Servidor'**
  String get settingsSearchServer;

  /// Pista del selector de servidor de búsqueda
  ///
  /// In es, this message translates to:
  /// **'Se usará para buscar libros por ISBN o título'**
  String get settingsSearchServerHint;

  /// Encabezado de sección de datos
  ///
  /// In es, this message translates to:
  /// **'Gestión de datos'**
  String get settingsSectionData;

  /// No description provided for @dataManagementOpenShelf.
  ///
  /// In es, this message translates to:
  /// **'OpenShelf'**
  String get dataManagementOpenShelf;

  /// No description provided for @dataManagementBookshelf.
  ///
  /// In es, this message translates to:
  /// **'Bookshelf'**
  String get dataManagementBookshelf;

  /// No description provided for @dataManagementGoodreads.
  ///
  /// In es, this message translates to:
  /// **'Goodreads'**
  String get dataManagementGoodreads;

  /// No description provided for @dataManagementLibraryThing.
  ///
  /// In es, this message translates to:
  /// **'LibraryThing'**
  String get dataManagementLibraryThing;

  /// No description provided for @dataManagementImport.
  ///
  /// In es, this message translates to:
  /// **'Importar libros'**
  String get dataManagementImport;

  /// No description provided for @dataManagementExport.
  ///
  /// In es, this message translates to:
  /// **'Exportar libros'**
  String get dataManagementExport;

  /// No description provided for @dataManagementImportHint.
  ///
  /// In es, this message translates to:
  /// **'Importar desde CSV de {source}'**
  String dataManagementImportHint(String source);

  /// No description provided for @dataManagementImportHintJson.
  ///
  /// In es, this message translates to:
  /// **'Importar desde JSON de {source}'**
  String dataManagementImportHintJson(Object source);

  /// No description provided for @dataManagementExportHint.
  ///
  /// In es, this message translates to:
  /// **'Exportar a CSV de {source}'**
  String dataManagementExportHint(String source);

  /// No description provided for @dataManagementExportHintJson.
  ///
  /// In es, this message translates to:
  /// **'Exportar a JSON de {source}'**
  String dataManagementExportHintJson(Object source);

  /// No description provided for @dataManagementRestoreBackup.
  ///
  /// In es, this message translates to:
  /// **'Restaurar copia de seguridad'**
  String get dataManagementRestoreBackup;

  /// No description provided for @dataManagementRestoreBackupHint.
  ///
  /// In es, this message translates to:
  /// **'Restaurar desde CSV/ZIP de OpenShelf'**
  String get dataManagementRestoreBackupHint;

  /// No description provided for @dataManagementCreateBackup.
  ///
  /// In es, this message translates to:
  /// **'Crear copia de seguridad'**
  String get dataManagementCreateBackup;

  /// No description provided for @dataManagementCreateBackupHint.
  ///
  /// In es, this message translates to:
  /// **'Exportación completa con opción de portadas'**
  String get dataManagementCreateBackupHint;

  /// Opción de importar desde Bookshelf
  ///
  /// In es, this message translates to:
  /// **'Importar desde Bookshelf'**
  String get settingsImportBookshelf;

  /// Pista de importación
  ///
  /// In es, this message translates to:
  /// **'Importar libros desde un archivo CSV'**
  String get settingsImportBookshelfHint;

  /// Título de exportación
  ///
  /// In es, this message translates to:
  /// **'Exportar biblioteca'**
  String get settingsExportCsv;

  /// Pista de exportación
  ///
  /// In es, this message translates to:
  /// **'Exportar todos los libros a un archivo CSV'**
  String get settingsExportCsvHint;

  /// Título de restauración
  ///
  /// In es, this message translates to:
  /// **'Restaurar biblioteca'**
  String get settingsFullBackup;

  /// Pista de restauración
  ///
  /// In es, this message translates to:
  /// **'Restaurar libros desde una copia de seguridad CSV'**
  String get settingsFullBackupHint;

  /// No description provided for @settingsAllFilesAccess.
  ///
  /// In es, this message translates to:
  /// **'Acceso a todos los archivos'**
  String get settingsAllFilesAccess;

  /// No description provided for @settingsAllFilesAccessSub.
  ///
  /// In es, this message translates to:
  /// **'Necesario para mover la base de datos a carpetas externas (Android 11+)'**
  String get settingsAllFilesAccessSub;

  /// No description provided for @settingsAllFilesAccessInfo.
  ///
  /// In es, this message translates to:
  /// **'Este permiso permite a Openshelf gestionar archivos fuera de su directorio privado. Es necesario para mover la base de datos a una carpeta personalizada. Nota: Es posible que la aplicación se cierre automáticamente al conceder este permiso.'**
  String get settingsAllFilesAccessInfo;

  /// No description provided for @settingsAutoNoCoverTitle.
  ///
  /// In es, this message translates to:
  /// **'Estantería sin portadas'**
  String get settingsAutoNoCoverTitle;

  /// No description provided for @settingsAutoNoCoverSub.
  ///
  /// In es, this message translates to:
  /// **'Crea automáticamente una estantería si faltan portadas'**
  String get settingsAutoNoCoverSub;

  /// No description provided for @noCoverShelfTitle.
  ///
  /// In es, this message translates to:
  /// **'Libros sin portada'**
  String get noCoverShelfTitle;

  /// No description provided for @settingsCompressImagesTitle.
  ///
  /// In es, this message translates to:
  /// **'Comprimir portadas automáticamente'**
  String get settingsCompressImagesTitle;

  /// No description provided for @settingsCompressImagesSub.
  ///
  /// In es, this message translates to:
  /// **'Reduce el peso de las imágenes al guardarlas o importarlas'**
  String get settingsCompressImagesSub;

  /// No description provided for @settingsBatchCompressTitle.
  ///
  /// In es, this message translates to:
  /// **'Optimizar biblioteca ahora'**
  String get settingsBatchCompressTitle;

  /// No description provided for @settingsBatchCompressSub.
  ///
  /// In es, this message translates to:
  /// **'Comprime todas las portadas existentes que no estén optimizadas'**
  String get settingsBatchCompressSub;

  /// No description provided for @settingsBatchCompressSuccess.
  ///
  /// In es, this message translates to:
  /// **'Se han optimizado {count} portadas.'**
  String settingsBatchCompressSuccess(int count);

  /// Título del diálogo de exportación
  ///
  /// In es, this message translates to:
  /// **'Exportar biblioteca'**
  String get exportTitle;

  /// Pregunta sobre portadas en exportación
  ///
  /// In es, this message translates to:
  /// **'¿Quieres incluir las imágenes de las portadas en la copia de seguridad? (Se creará un archivo ZIP junto al CSV)'**
  String get exportCoversPrompt;

  /// Título de restauración de portadas
  ///
  /// In es, this message translates to:
  /// **'Restaurar portadas'**
  String get importRestoreCoversTitle;

  /// Pregunta sobre portadas en importación
  ///
  /// In es, this message translates to:
  /// **'¿Tienes también un archivo ZIP con las portadas para restaurar?'**
  String get importRestoreCoversPrompt;

  /// Botón Sí
  ///
  /// In es, this message translates to:
  /// **'Sí'**
  String get yes;

  /// Botón No
  ///
  /// In es, this message translates to:
  /// **'No'**
  String get no;

  /// Opción de desarrollador para limpiar base de datos
  ///
  /// In es, this message translates to:
  /// **'BORRAR TODOS LOS LIBROS (DEV)'**
  String get devDeleteAllBooks;

  /// No description provided for @settingsDevClearDbSub.
  ///
  /// In es, this message translates to:
  /// **'Herramienta de desarrollador: limpiar base de datos'**
  String get settingsDevClearDbSub;

  /// No description provided for @settingsDevDbCleared.
  ///
  /// In es, this message translates to:
  /// **'Base de datos limpiada'**
  String get settingsDevDbCleared;

  /// No description provided for @settingsImportSelectBackup.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar copia de seguridad de Openshelf'**
  String get settingsImportSelectBackup;

  /// No description provided for @settingsImportSelectCovers.
  ///
  /// In es, this message translates to:
  /// **'Seleccionar ZIP de portadas de Openshelf'**
  String get settingsImportSelectCovers;

  /// Título de confirmación de borrado dev
  ///
  /// In es, this message translates to:
  /// **'¿Vaciar Biblioteca?'**
  String get devDeleteConfirmTitle;

  /// Contenido de confirmación de borrado dev
  ///
  /// In es, this message translates to:
  /// **'Esto eliminará permanentemente TODOS los libros y categorías. Solo para pruebas. ¿Continuar?'**
  String get devDeleteConfirmContent;

  /// No description provided for @importSuccess.
  ///
  /// In es, this message translates to:
  /// **'Importación completada: {count} libros añadidos.'**
  String importSuccess(int count);

  /// No description provided for @importPartial.
  ///
  /// In es, this message translates to:
  /// **'Importación parcial: {added} añadidos, {skipped} omitidos.'**
  String importPartial(int added, int skipped);

  /// Título de la tarjeta de API key de Google Books
  ///
  /// In es, this message translates to:
  /// **'Google Books API key'**
  String get settingsApiKeyTitle;

  /// Mensaje cuando la API key está configurada
  ///
  /// In es, this message translates to:
  /// **'Clave configurada. Google Books está disponible.'**
  String get settingsApiKeyConfigured;

  /// Mensaje cuando no hay API key configurada
  ///
  /// In es, this message translates to:
  /// **'Sin clave, Google Books usará Open Library como alternativa.'**
  String get settingsApiKeyMissing;

  /// Placeholder del campo de API key
  ///
  /// In es, this message translates to:
  /// **'AIza...'**
  String get settingsApiKeyHint;

  /// Tooltip del botón de mostrar API key
  ///
  /// In es, this message translates to:
  /// **'Mostrar'**
  String get settingsApiKeyShow;

  /// Tooltip del botón de ocultar API key
  ///
  /// In es, this message translates to:
  /// **'Ocultar'**
  String get settingsApiKeyHide;

  /// Botón de guardar API key
  ///
  /// In es, this message translates to:
  /// **'Guardar clave'**
  String get settingsApiKeySave;

  /// Snackbar de confirmación al guardar API key
  ///
  /// In es, this message translates to:
  /// **'Clave guardada'**
  String get settingsApiKeySaved;

  /// Tooltip del botón de borrar API key
  ///
  /// In es, this message translates to:
  /// **'Borrar clave'**
  String get settingsApiKeyClear;

  /// Botón de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Cómo obtenerla'**
  String get settingsApiKeyHowTo;

  /// Título del sheet de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Cómo obtener una clave de Google Books'**
  String get settingsApiKeyInstructionsTitle;

  /// Paso 1 de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Abre console.cloud.google.com e inicia sesión con tu cuenta de Google.'**
  String get settingsApiKeyStep1;

  /// Paso 2 de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Crea un proyecto nuevo (el nombre es indiferente).'**
  String get settingsApiKeyStep2;

  /// Paso 3 de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Ve a APIs y servicios → Biblioteca, busca \"Books API\" y actívala.'**
  String get settingsApiKeyStep3;

  /// Paso 4 de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Ve a APIs y servicios → Credenciales → Crear credenciales → Clave de API.'**
  String get settingsApiKeyStep4;

  /// Paso 5 de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Opcional pero recomendado: restringe la clave a la Books API únicamente.'**
  String get settingsApiKeyStep5;

  /// Paso 6 de instrucciones de API key
  ///
  /// In es, this message translates to:
  /// **'Copia la clave resultante (empieza por \"AIza…\") y pégala en el campo de arriba.'**
  String get settingsApiKeyStep6;

  /// Nota informativa sobre la API key
  ///
  /// In es, this message translates to:
  /// **'La clave es gratuita y permite hasta 1.000 búsquedas diarias. No se comparte con nadie: se guarda solo en este dispositivo.'**
  String get settingsApiKeyNote;

  /// Placeholder del campo de búsqueda de libros
  ///
  /// In es, this message translates to:
  /// **'Título, autor o ISBN...'**
  String get bookSearchHint;

  /// Mensaje inicial de la pantalla de búsqueda
  ///
  /// In es, this message translates to:
  /// **'Busca por título, autor o ISBN'**
  String get bookSearchPrompt;

  /// Mensaje de sin resultados en búsqueda
  ///
  /// In es, this message translates to:
  /// **'Sin resultados para \"{query}\"'**
  String bookSearchNoResults(String query);

  /// Aviso de proveedores que contribuyeron a la búsqueda
  ///
  /// In es, this message translates to:
  /// **'Resultados de: {providers}.'**
  String bookSearchProvidersNotice(String providers);

  /// Etiqueta para el resultado recomendado
  ///
  /// In es, this message translates to:
  /// **'RECOMENDADO POR OPENSHELF'**
  String get bookSearchRecommended;

  /// No description provided for @bookSearchRecommendedSource.
  ///
  /// In es, this message translates to:
  /// **'Recomendado por Openshelf'**
  String get bookSearchRecommendedSource;

  /// No description provided for @bookSearchServerOpenLibrary.
  ///
  /// In es, this message translates to:
  /// **'Open Library'**
  String get bookSearchServerOpenLibrary;

  /// No description provided for @bookSearchServerGoogleBooks.
  ///
  /// In es, this message translates to:
  /// **'Google Books'**
  String get bookSearchServerGoogleBooks;

  /// No description provided for @bookSearchServerInventaire.
  ///
  /// In es, this message translates to:
  /// **'Inventaire.io'**
  String get bookSearchServerInventaire;

  /// No description provided for @bookSearchServerAnnasArchive.
  ///
  /// In es, this message translates to:
  /// **'Anna\'s Archive'**
  String get bookSearchServerAnnasArchive;

  /// Panel de búsqueda: pestaña Estado
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get searchTabStatus;

  /// Panel de búsqueda: pestaña Sello
  ///
  /// In es, this message translates to:
  /// **'Sello'**
  String get searchTabImprint;

  /// Panel de búsqueda: pestaña Categoría
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get searchTabCategory;

  /// Panel de búsqueda: pestaña Colección
  ///
  /// In es, this message translates to:
  /// **'Colección'**
  String get searchTabCollection;

  /// No description provided for @searchFilterStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado: {value}'**
  String searchFilterStatus(String value);

  /// No description provided for @searchFilterImprint.
  ///
  /// In es, this message translates to:
  /// **'Sello: {value}'**
  String searchFilterImprint(String value);

  /// No description provided for @searchFilterCategory.
  ///
  /// In es, this message translates to:
  /// **'Cat.: {value}'**
  String searchFilterCategory(String value);

  /// No description provided for @searchFilterCollection.
  ///
  /// In es, this message translates to:
  /// **'Col.: {value}'**
  String searchFilterCollection(String value);

  /// No description provided for @searchActiveFilters.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 filtro activo} other{{count} filtros activos}}'**
  String searchActiveFilters(int count);

  /// No description provided for @searchSaveAsShelf.
  ///
  /// In es, this message translates to:
  /// **'Guardar como estantería'**
  String get searchSaveAsShelf;

  /// No description provided for @shelfShowInLibrary.
  ///
  /// In es, this message translates to:
  /// **'Mostrar en biblioteca'**
  String get shelfShowInLibrary;

  /// Botón para limpiar todos los filtros de búsqueda
  ///
  /// In es, this message translates to:
  /// **'Limpiar todo'**
  String get searchClearAll;

  /// Mensaje de éxito al añadir libro
  ///
  /// In es, this message translates to:
  /// **'Añadido a la biblioteca'**
  String get addedToLibrary;

  /// Error cuando el ISBN ya existe
  ///
  /// In es, this message translates to:
  /// **'Ya está en la biblioteca'**
  String get errorDuplicateIsbn;

  /// Título del aviso de libro duplicado
  ///
  /// In es, this message translates to:
  /// **'Libro duplicado'**
  String get bookDuplicateTitle;

  /// Contenido del aviso de libro duplicado
  ///
  /// In es, this message translates to:
  /// **'Ya tienes un libro con el ISBN {isbn} en tu biblioteca.'**
  String bookDuplicateContent(String isbn);

  /// Error: falta API key de Google Books
  ///
  /// In es, this message translates to:
  /// **'Google Books requiere una clave de API.\nConfigúrala en Ajustes → Búsqueda de libros.'**
  String get bookSearchErrorNoApiKey;

  /// Error: rate limit de Google Books
  ///
  /// In es, this message translates to:
  /// **'Google Books ha limitado las peticiones.\nEspera un momento e inténtalo de nuevo.'**
  String get bookSearchErrorRateLimit;

  /// Error de red en búsqueda
  ///
  /// In es, this message translates to:
  /// **'No se pudo conectar con ningún servidor.\nComprueba tu conexión e inténtalo de nuevo.'**
  String get bookSearchErrorNetwork;

  /// Título del sheet de búsqueda de portadas
  ///
  /// In es, this message translates to:
  /// **'Portadas'**
  String get coverPickerTitle;

  /// Subtítulo del sheet con ISBN
  ///
  /// In es, this message translates to:
  /// **'ISBN {isbn}'**
  String coverPickerIsbnLabel(String isbn);

  /// Sin portadas encontradas
  ///
  /// In es, this message translates to:
  /// **'No se encontraron portadas para este libro.'**
  String get coverPickerNoResults;

  /// Error de red en búsqueda de portadas
  ///
  /// In es, this message translates to:
  /// **'No se pudo conectar. Comprueba tu conexión.'**
  String get coverPickerNetworkError;

  /// Progreso de carga de portadas
  ///
  /// In es, this message translates to:
  /// **'{loaded} / {total}'**
  String coverPickerProgress(int loaded, int total);

  /// Título de la pantalla de estadísticas
  ///
  /// In es, this message translates to:
  /// **'Estadísticas'**
  String get statsTitle;

  /// Placeholder de estadísticas
  ///
  /// In es, this message translates to:
  /// **'Tus estadísticas aparecerán aquí'**
  String get statsPlaceholder;

  /// Subtítulo del estado vacío de estadísticas
  ///
  /// In es, this message translates to:
  /// **'Añade widgets para ver tus hábitos de lectura, metas y récords personales.'**
  String get statsEmptySubtitle;

  /// No description provided for @statsAddFirstWidget.
  ///
  /// In es, this message translates to:
  /// **'Añadir primer widget'**
  String get statsAddFirstWidget;

  /// No description provided for @statsAddWidgetTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir widget'**
  String get statsAddWidgetTitle;

  /// No description provided for @statsGoalTargetShelf.
  ///
  /// In es, this message translates to:
  /// **'Estantería objetivo'**
  String get statsGoalTargetShelf;

  /// No description provided for @searchFilterIsbnLabel.
  ///
  /// In es, this message translates to:
  /// **'ISBN: {isbn}'**
  String searchFilterIsbnLabel(String isbn);

  /// No description provided for @searchFilterLanguageLabel.
  ///
  /// In es, this message translates to:
  /// **'Idioma: {language}'**
  String searchFilterLanguageLabel(String language);

  /// No description provided for @searchFilterAuthorLabel.
  ///
  /// In es, this message translates to:
  /// **'Autor: {author}'**
  String searchFilterAuthorLabel(String author);

  /// No description provided for @searchFilterSubtitleLabel.
  ///
  /// In es, this message translates to:
  /// **'Subtítulo: {subtitle}'**
  String searchFilterSubtitleLabel(String subtitle);

  /// No description provided for @searchFilterTranslatorLabel.
  ///
  /// In es, this message translates to:
  /// **'Traductor: {translator}'**
  String searchFilterTranslatorLabel(String translator);

  /// No description provided for @searchFilterPublisherLabel.
  ///
  /// In es, this message translates to:
  /// **'Editorial: {publisher}'**
  String searchFilterPublisherLabel(String publisher);

  /// No description provided for @statsGoalTitle.
  ///
  /// In es, this message translates to:
  /// **'META'**
  String get statsGoalTitle;

  /// No description provided for @statsGoalFullTitle.
  ///
  /// In es, this message translates to:
  /// **'META DE LECTURA'**
  String get statsGoalFullTitle;

  /// No description provided for @statsGoalUnitBooks.
  ///
  /// In es, this message translates to:
  /// **'libros'**
  String get statsGoalUnitBooks;

  /// No description provided for @statsGoalUnitPages.
  ///
  /// In es, this message translates to:
  /// **'págs'**
  String get statsGoalUnitPages;

  /// No description provided for @statsGoalRemaining.
  ///
  /// In es, this message translates to:
  /// **'Faltan {count}'**
  String statsGoalRemaining(int count);

  /// No description provided for @statsGoalCompleted.
  ///
  /// In es, this message translates to:
  /// **'¡Listo!'**
  String get statsGoalCompleted;

  /// No description provided for @statsGoalNew.
  ///
  /// In es, this message translates to:
  /// **'Nueva meta'**
  String get statsGoalNew;

  /// No description provided for @statsGoalEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar meta'**
  String get statsGoalEdit;

  /// No description provided for @statsGoalDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get statsGoalDelete;

  /// No description provided for @statsGoalNameLabel.
  ///
  /// In es, this message translates to:
  /// **'Nombre (ej: Reto 2026)'**
  String get statsGoalNameLabel;

  /// No description provided for @statsGoalTypeLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get statsGoalTypeLabel;

  /// No description provided for @statsGoalTypeBooks.
  ///
  /// In es, this message translates to:
  /// **'Libros leídos'**
  String get statsGoalTypeBooks;

  /// No description provided for @statsGoalTypePages.
  ///
  /// In es, this message translates to:
  /// **'Páginas leídas'**
  String get statsGoalTypePages;

  /// No description provided for @statsGoalTargetLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo numérico'**
  String get statsGoalTargetLabel;

  /// No description provided for @statsGoalFromLabel.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get statsGoalFromLabel;

  /// No description provided for @statsGoalToLabel.
  ///
  /// In es, this message translates to:
  /// **'Hasta'**
  String get statsGoalToLabel;

  /// No description provided for @statsPagesTitle.
  ///
  /// In es, this message translates to:
  /// **'PÁGINAS'**
  String get statsPagesTitle;

  /// No description provided for @statsPagesSub.
  ///
  /// In es, this message translates to:
  /// **'páginas leídas'**
  String get statsPagesSub;

  /// No description provided for @statsStreakTitle.
  ///
  /// In es, this message translates to:
  /// **'RACHA'**
  String get statsStreakTitle;

  /// No description provided for @statsStreakSub.
  ///
  /// In es, this message translates to:
  /// **'días seguidos'**
  String get statsStreakSub;

  /// No description provided for @statsStatusTitle.
  ///
  /// In es, this message translates to:
  /// **'ESTADOS'**
  String get statsStatusTitle;

  /// No description provided for @statsAddedTitle.
  ///
  /// In es, this message translates to:
  /// **'LIBROS AÑADIDOS'**
  String get statsAddedTitle;

  /// No description provided for @statsAddedNoData.
  ///
  /// In es, this message translates to:
  /// **'Sin datos'**
  String get statsAddedNoData;

  /// No description provided for @statsCategoriesTitle.
  ///
  /// In es, this message translates to:
  /// **'CATEGORÍAS'**
  String get statsCategoriesTitle;

  /// No description provided for @statsYearsTitle.
  ///
  /// In es, this message translates to:
  /// **'AÑOS DE PUBLICACIÓN'**
  String get statsYearsTitle;

  /// No description provided for @statsReadingTitle.
  ///
  /// In es, this message translates to:
  /// **'LECTURA'**
  String get statsReadingTitle;

  /// No description provided for @statsReadingNowTitle.
  ///
  /// In es, this message translates to:
  /// **'LEYENDO AHORA'**
  String get statsReadingNowTitle;

  /// No description provided for @statsReadingNone.
  ///
  /// In es, this message translates to:
  /// **'Nada en lectura'**
  String get statsReadingNone;

  /// No description provided for @statsReadByYearTitle.
  ///
  /// In es, this message translates to:
  /// **'LIBROS LEÍDOS POR AÑO'**
  String get statsReadByYearTitle;

  /// No description provided for @statsCollectionsTitle.
  ///
  /// In es, this message translates to:
  /// **'COLECCIONES'**
  String get statsCollectionsTitle;

  /// No description provided for @statsLastAddedTitle.
  ///
  /// In es, this message translates to:
  /// **'ÚLTIMOS AÑADIDOS'**
  String get statsLastAddedTitle;

  /// No description provided for @statsDailyReadingTitle.
  ///
  /// In es, this message translates to:
  /// **'LECTURA DIARIA'**
  String get statsDailyReadingTitle;

  /// No description provided for @statsAvgPagesTitle.
  ///
  /// In es, this message translates to:
  /// **'PÁGINAS PROMEDIO'**
  String get statsAvgPagesTitle;

  /// No description provided for @statsAvgPagesSub.
  ///
  /// In es, this message translates to:
  /// **'páginas por libro'**
  String get statsAvgPagesSub;

  /// No description provided for @statsOptPagesTitle.
  ///
  /// In es, this message translates to:
  /// **'Páginas totales'**
  String get statsOptPagesTitle;

  /// No description provided for @statsOptPagesSub.
  ///
  /// In es, this message translates to:
  /// **'Total de páginas leídas'**
  String get statsOptPagesSub;

  /// No description provided for @statsOptStreakTitle.
  ///
  /// In es, this message translates to:
  /// **'Racha'**
  String get statsOptStreakTitle;

  /// No description provided for @statsOptStreakSub.
  ///
  /// In es, this message translates to:
  /// **'Días consecutivos leyendo'**
  String get statsOptStreakSub;

  /// No description provided for @statsOptGoalTitle.
  ///
  /// In es, this message translates to:
  /// **'Meta de lectura'**
  String get statsOptGoalTitle;

  /// No description provided for @statsOptGoalSub.
  ///
  /// In es, this message translates to:
  /// **'Libros, estanterías o colecciones'**
  String get statsOptGoalSub;

  /// No description provided for @statsOptStatusTitle.
  ///
  /// In es, this message translates to:
  /// **'Estados de lectura'**
  String get statsOptStatusTitle;

  /// No description provided for @statsOptStatusSub.
  ///
  /// In es, this message translates to:
  /// **'Libros por estado'**
  String get statsOptStatusSub;

  /// No description provided for @statsOptCurrentTitle.
  ///
  /// In es, this message translates to:
  /// **'Libro actual'**
  String get statsOptCurrentTitle;

  /// No description provided for @statsOptCurrentSub.
  ///
  /// In es, this message translates to:
  /// **'Progreso de lectura en curso'**
  String get statsOptCurrentSub;

  /// No description provided for @statsOptAddedTimeTitle.
  ///
  /// In es, this message translates to:
  /// **'Libros añadidos'**
  String get statsOptAddedTimeTitle;

  /// No description provided for @statsOptAddedTimeSub.
  ///
  /// In es, this message translates to:
  /// **'Gráfico temporal de adquisiciones'**
  String get statsOptAddedTimeSub;

  /// No description provided for @statsOptCategoriesTitle.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get statsOptCategoriesTitle;

  /// No description provided for @statsOptCategoriesSub.
  ///
  /// In es, this message translates to:
  /// **'Distribución por géneros'**
  String get statsOptCategoriesSub;

  /// No description provided for @statsOptYearsTitle.
  ///
  /// In es, this message translates to:
  /// **'Año de publicación'**
  String get statsOptYearsTitle;

  /// No description provided for @statsOptYearsSub.
  ///
  /// In es, this message translates to:
  /// **'Histograma histórico'**
  String get statsOptYearsSub;

  /// No description provided for @statsOptReadYearTitle.
  ///
  /// In es, this message translates to:
  /// **'Leídos por año'**
  String get statsOptReadYearTitle;

  /// No description provided for @statsOptReadYearSub.
  ///
  /// In es, this message translates to:
  /// **'Gráfico de lectura anual'**
  String get statsOptReadYearSub;

  /// No description provided for @statsOptCollectionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Colecciones'**
  String get statsOptCollectionsTitle;

  /// No description provided for @statsOptCollectionsSub.
  ///
  /// In es, this message translates to:
  /// **'Libros por colección'**
  String get statsOptCollectionsSub;

  /// No description provided for @statsOptLastAddedTitle.
  ///
  /// In es, this message translates to:
  /// **'Últimos añadidos'**
  String get statsOptLastAddedTitle;

  /// No description provided for @statsOptLastAddedSub.
  ///
  /// In es, this message translates to:
  /// **'Recién llegados'**
  String get statsOptLastAddedSub;

  /// No description provided for @statsOptAvgPagesTitle.
  ///
  /// In es, this message translates to:
  /// **'Extensión promedio'**
  String get statsOptAvgPagesTitle;

  /// No description provided for @statsOptAvgPagesSub.
  ///
  /// In es, this message translates to:
  /// **'Páginas promedio por libro'**
  String get statsOptAvgPagesSub;

  /// No description provided for @statsOptReadListTitle.
  ///
  /// In es, this message translates to:
  /// **'Lista de leídos'**
  String get statsOptReadListTitle;

  /// No description provided for @statsOptReadListSub.
  ///
  /// In es, this message translates to:
  /// **'Libros leídos en un periodo'**
  String get statsOptReadListSub;

  /// No description provided for @statsOptAvgCompletionTitle.
  ///
  /// In es, this message translates to:
  /// **'Tiempo de lectura'**
  String get statsOptAvgCompletionTitle;

  /// No description provided for @statsOptAvgCompletionSub.
  ///
  /// In es, this message translates to:
  /// **'Tiempo promedio en terminar un libro'**
  String get statsOptAvgCompletionSub;

  /// No description provided for @statsOptDailyReadingTitle.
  ///
  /// In es, this message translates to:
  /// **'Lectura diaria'**
  String get statsOptDailyReadingTitle;

  /// No description provided for @statsOptDailyReadingSub.
  ///
  /// In es, this message translates to:
  /// **'Páginas leídas por día'**
  String get statsOptDailyReadingSub;

  /// No description provided for @statsAvgCompletionValue.
  ///
  /// In es, this message translates to:
  /// **'{days} días'**
  String statsAvgCompletionValue(int days);

  /// No description provided for @statsPeriodThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Leídos este mes'**
  String get statsPeriodThisMonth;

  /// No description provided for @statsPeriodLast3Months.
  ///
  /// In es, this message translates to:
  /// **'Últimos 3 meses'**
  String get statsPeriodLast3Months;

  /// No description provided for @statsPeriodThisYear.
  ///
  /// In es, this message translates to:
  /// **'Leídos este año'**
  String get statsPeriodThisYear;

  /// No description provided for @statsPeriodLast3Years.
  ///
  /// In es, this message translates to:
  /// **'Últimos 3 años'**
  String get statsPeriodLast3Years;

  /// No description provided for @tabMore.
  ///
  /// In es, this message translates to:
  /// **'más'**
  String get tabMore;

  /// No description provided for @sortTitle.
  ///
  /// In es, this message translates to:
  /// **'Ordenar'**
  String get sortTitle;

  /// Botón para abrir los ajustes del sistema
  ///
  /// In es, this message translates to:
  /// **'Abrir ajustes'**
  String get openSettings;

  /// Título del diálogo de permiso denegado permanentemente
  ///
  /// In es, this message translates to:
  /// **'Permiso necesario'**
  String get permissionRequired;

  /// No description provided for @paginationMarkersAndIndices.
  ///
  /// In es, this message translates to:
  /// **'Secciones y marcadores'**
  String get paginationMarkersAndIndices;

  /// No description provided for @paginationSaveProgress.
  ///
  /// In es, this message translates to:
  /// **'Guardar Progreso'**
  String get paginationSaveProgress;

  /// No description provided for @paginationAllPagesAssigned.
  ///
  /// In es, this message translates to:
  /// **'Todas las páginas ya han sido asignadas.'**
  String get paginationAllPagesAssigned;

  /// No description provided for @paginationChooseColor.
  ///
  /// In es, this message translates to:
  /// **'Elegir color'**
  String get paginationChooseColor;

  /// No description provided for @paginationSegmentRequired.
  ///
  /// In es, this message translates to:
  /// **'Segmento {index}: Todos los campos de página son obligatorios.'**
  String paginationSegmentRequired(Object index);

  /// No description provided for @paginationSegmentStartGreater.
  ///
  /// In es, this message translates to:
  /// **'Segmento {index}: El inicio no puede ser mayor que el fin.'**
  String paginationSegmentStartGreater(Object index);

  /// No description provided for @paginationSegmentExceedsTotal.
  ///
  /// In es, this message translates to:
  /// **'Segmento {index}: Los valores exceden el total de páginas ({total}).'**
  String paginationSegmentExceedsTotal(int index, int total);

  /// No description provided for @paginationSegmentOverlap.
  ///
  /// In es, this message translates to:
  /// **'El segmento {index1} se solapa con el segmento {index2}'**
  String paginationSegmentOverlap(String index1, String index2);

  /// No description provided for @paginationAdvancedConfig.
  ///
  /// In es, this message translates to:
  /// **'Configuración avanzada'**
  String get paginationAdvancedConfig;

  /// No description provided for @paginationBlocksSegments.
  ///
  /// In es, this message translates to:
  /// **'BLOQUES / SEGMENTOS'**
  String get paginationBlocksSegments;

  /// No description provided for @paginationNoSegmentsDefined.
  ///
  /// In es, this message translates to:
  /// **'No hay segmentos definidos. Se usa el rango 1-N por defecto.'**
  String get paginationNoSegmentsDefined;

  /// No description provided for @paginationAddBlock.
  ///
  /// In es, this message translates to:
  /// **'Añadir bloque'**
  String get paginationAddBlock;

  /// No description provided for @paginationAllPagesAssignedNote.
  ///
  /// In es, this message translates to:
  /// **'Nota: Ya has asignado todas las páginas disponibles.'**
  String get paginationAllPagesAssignedNote;

  /// No description provided for @paginationPagesRemainingWarning.
  ///
  /// In es, this message translates to:
  /// **'Aviso: Quedan {count} páginas físicas sin asignar.'**
  String paginationPagesRemainingWarning(int count);

  /// No description provided for @paginationPhysicalTotalNote.
  ///
  /// In es, this message translates to:
  /// **'Nota: El total de páginas se refiere a las páginas físicas del libro (hojas totales).'**
  String get paginationPhysicalTotalNote;

  /// No description provided for @paginationCorrectErrors.
  ///
  /// In es, this message translates to:
  /// **'CORRIJA LOS SIGUIENTES ERRORES:'**
  String get paginationCorrectErrors;

  /// No description provided for @paginationMarkersLabels.
  ///
  /// In es, this message translates to:
  /// **'MARCADORES / ETIQUETAS'**
  String get paginationMarkersLabels;

  /// No description provided for @paginationMarkerDefaultName.
  ///
  /// In es, this message translates to:
  /// **'Marcador'**
  String get paginationMarkerDefaultName;

  /// No description provided for @paginationSegmentsDefaultName.
  ///
  /// In es, this message translates to:
  /// **'Bloque'**
  String get paginationSegmentsDefaultName;

  /// No description provided for @paginationAddMarker.
  ///
  /// In es, this message translates to:
  /// **'Añadir marcador'**
  String get paginationAddMarker;

  /// No description provided for @paginationLabelOptional.
  ///
  /// In es, this message translates to:
  /// **'Etiqueta (opcional)'**
  String get paginationLabelOptional;

  /// No description provided for @paginationType.
  ///
  /// In es, this message translates to:
  /// **'Tipo:'**
  String get paginationType;

  /// No description provided for @paginationArabic.
  ///
  /// In es, this message translates to:
  /// **'Arábigo'**
  String get paginationArabic;

  /// No description provided for @paginationRoman.
  ///
  /// In es, this message translates to:
  /// **'Romano'**
  String get paginationRoman;

  /// No description provided for @paginationOffset.
  ///
  /// In es, this message translates to:
  /// **'Offset'**
  String get paginationOffset;

  /// No description provided for @paginationMarkerLabel.
  ///
  /// In es, this message translates to:
  /// **'Etiqueta del marcador'**
  String get paginationMarkerLabel;

  /// No description provided for @paginationVisualPage.
  ///
  /// In es, this message translates to:
  /// **'Página Visual'**
  String get paginationVisualPage;

  /// No description provided for @paginationVisualPageHint.
  ///
  /// In es, this message translates to:
  /// **'Ej: xiv o 501'**
  String get paginationVisualPageHint;

  /// No description provided for @paginationPhysicalLabel.
  ///
  /// In es, this message translates to:
  /// **'Física: {page}'**
  String paginationPhysicalLabel(Object page);

  /// No description provided for @paginationAdjustsAutomatically.
  ///
  /// In es, this message translates to:
  /// **'Se ajusta automáticamente'**
  String get paginationAdjustsAutomatically;

  /// No description provided for @paginationVisualMode.
  ///
  /// In es, this message translates to:
  /// **'Modo visual'**
  String get paginationVisualMode;

  /// No description provided for @paginationRestartFromZero.
  ///
  /// In es, this message translates to:
  /// **'Empezar desde 0 en modo visual'**
  String get paginationRestartFromZero;

  /// No description provided for @paginationEquivalentPhysical.
  ///
  /// In es, this message translates to:
  /// **'Equivale a físicas: {start} - {end}'**
  String paginationEquivalentPhysical(int start, int end);

  /// No description provided for @paginationSectionLabel.
  ///
  /// In es, this message translates to:
  /// **'Sección {index}'**
  String paginationSectionLabel(int index);

  /// No description provided for @paginationProgress.
  ///
  /// In es, this message translates to:
  /// **'{current} / {total}'**
  String paginationProgress(String current, String total);

  /// No description provided for @searchModeBasic.
  ///
  /// In es, this message translates to:
  /// **'Básica'**
  String get searchModeBasic;

  /// No description provided for @searchModeAdvanced.
  ///
  /// In es, this message translates to:
  /// **'Avanzada'**
  String get searchModeAdvanced;

  /// No description provided for @searchModeBoolean.
  ///
  /// In es, this message translates to:
  /// **'Booleana'**
  String get searchModeBoolean;

  /// No description provided for @searchAddCondition.
  ///
  /// In es, this message translates to:
  /// **'Añadir condición'**
  String get searchAddCondition;

  /// No description provided for @searchPreview.
  ///
  /// In es, this message translates to:
  /// **'Vista previa'**
  String get searchPreview;

  /// No description provided for @searchFieldTitle.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get searchFieldTitle;

  /// No description provided for @searchFieldAuthor.
  ///
  /// In es, this message translates to:
  /// **'Autor'**
  String get searchFieldAuthor;

  /// No description provided for @searchFieldPublisher.
  ///
  /// In es, this message translates to:
  /// **'Editorial'**
  String get searchFieldPublisher;

  /// No description provided for @searchFieldIsbn.
  ///
  /// In es, this message translates to:
  /// **'ISBN'**
  String get searchFieldIsbn;

  /// No description provided for @searchFieldLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get searchFieldLanguage;

  /// No description provided for @searchFieldOriginalTitle.
  ///
  /// In es, this message translates to:
  /// **'Título original'**
  String get searchFieldOriginalTitle;

  /// No description provided for @searchFieldOriginalLanguage.
  ///
  /// In es, this message translates to:
  /// **'Idioma original'**
  String get searchFieldOriginalLanguage;

  /// No description provided for @searchFieldYear.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get searchFieldYear;

  /// No description provided for @searchFieldPages.
  ///
  /// In es, this message translates to:
  /// **'Páginas'**
  String get searchFieldPages;

  /// No description provided for @searchFieldStatus.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get searchFieldStatus;

  /// No description provided for @searchFieldCategory.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get searchFieldCategory;

  /// No description provided for @searchFieldImprint.
  ///
  /// In es, this message translates to:
  /// **'Sello'**
  String get searchFieldImprint;

  /// No description provided for @searchFieldCollection.
  ///
  /// In es, this message translates to:
  /// **'Colección'**
  String get searchFieldCollection;

  /// No description provided for @searchFieldNoCover.
  ///
  /// In es, this message translates to:
  /// **'Sin portada'**
  String get searchFieldNoCover;

  /// No description provided for @searchFieldNotes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get searchFieldNotes;

  /// No description provided for @searchFieldHasNotes.
  ///
  /// In es, this message translates to:
  /// **'Tiene notas'**
  String get searchFieldHasNotes;

  /// No description provided for @searchOpContains.
  ///
  /// In es, this message translates to:
  /// **'contiene'**
  String get searchOpContains;

  /// No description provided for @searchOpExactly.
  ///
  /// In es, this message translates to:
  /// **'es exactamente'**
  String get searchOpExactly;

  /// No description provided for @searchOpStartsWith.
  ///
  /// In es, this message translates to:
  /// **'empieza por'**
  String get searchOpStartsWith;

  /// No description provided for @searchOpIncludes.
  ///
  /// In es, this message translates to:
  /// **'incluye'**
  String get searchOpIncludes;

  /// No description provided for @searchOpNotIncludes.
  ///
  /// In es, this message translates to:
  /// **'no incluye'**
  String get searchOpNotIncludes;

  /// No description provided for @searchOpIncludesAll.
  ///
  /// In es, this message translates to:
  /// **'incluye todos'**
  String get searchOpIncludesAll;

  /// No description provided for @searchOpEquals.
  ///
  /// In es, this message translates to:
  /// **'='**
  String get searchOpEquals;

  /// No description provided for @searchOpNotEquals.
  ///
  /// In es, this message translates to:
  /// **'≠'**
  String get searchOpNotEquals;

  /// No description provided for @searchOpGreaterThan.
  ///
  /// In es, this message translates to:
  /// **'>'**
  String get searchOpGreaterThan;

  /// No description provided for @searchOpLessThan.
  ///
  /// In es, this message translates to:
  /// **'<'**
  String get searchOpLessThan;

  /// No description provided for @searchOpBetween.
  ///
  /// In es, this message translates to:
  /// **'entre'**
  String get searchOpBetween;

  /// No description provided for @searchOpIs.
  ///
  /// In es, this message translates to:
  /// **'es'**
  String get searchOpIs;

  /// No description provided for @searchOpIsNot.
  ///
  /// In es, this message translates to:
  /// **'no es'**
  String get searchOpIsNot;

  /// No description provided for @paginationCurrentPageShort.
  ///
  /// In es, this message translates to:
  /// **'Pág.'**
  String get paginationCurrentPageShort;

  /// No description provided for @paginationStartPhysical.
  ///
  /// In es, this message translates to:
  /// **'Inicio (Físico)'**
  String get paginationStartPhysical;

  /// No description provided for @paginationEndPhysical.
  ///
  /// In es, this message translates to:
  /// **'Fin (Físico)'**
  String get paginationEndPhysical;

  /// No description provided for @paginationStartVisual.
  ///
  /// In es, this message translates to:
  /// **'Inicio (Visual)'**
  String get paginationStartVisual;

  /// No description provided for @paginationEndVisual.
  ///
  /// In es, this message translates to:
  /// **'Fin (Visual)'**
  String get paginationEndVisual;

  /// No description provided for @paginationAdvancedButton.
  ///
  /// In es, this message translates to:
  /// **'Avanzada'**
  String get paginationAdvancedButton;

  /// No description provided for @unknownAuthor.
  ///
  /// In es, this message translates to:
  /// **'Desconocido'**
  String get unknownAuthor;

  /// Explicación del permiso de almacenamiento denegado permanentemente
  ///
  /// In es, this message translates to:
  /// **'Para seleccionar una portada necesitas conceder acceso al almacenamiento. Puedes hacerlo desde los ajustes de la aplicación.'**
  String get storagePermissionExplanation;

  /// Explicación del permiso de cámara denegado permanentemente
  ///
  /// In es, this message translates to:
  /// **'Para hacer una foto necesitas conceder acceso a la cámara. Puedes hacerlo desde los ajustes de la aplicación.'**
  String get cameraPermissionExplanation;

  /// No description provided for @settingsAutoPruneTagsTitle.
  ///
  /// In es, this message translates to:
  /// **'Limpiar categorías huérfanas'**
  String get settingsAutoPruneTagsTitle;

  /// No description provided for @settingsAutoPruneTagsSub.
  ///
  /// In es, this message translates to:
  /// **'Elimina automáticamente las categorías que no se usan en ningún libro'**
  String get settingsAutoPruneTagsSub;

  /// No description provided for @settingsExcludedPruneTagsTitle.
  ///
  /// In es, this message translates to:
  /// **'Categorías excluidas'**
  String get settingsExcludedPruneTagsTitle;

  /// No description provided for @settingsExcludedPruneTagsSub.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =0{Sin categorías excluidas} =1{1 categoría protegida} other{{count} categorías protegidas}}'**
  String settingsExcludedPruneTagsSub(int count);

  /// No description provided for @settingsPruneWarningTitle.
  ///
  /// In es, this message translates to:
  /// **'Categorías huérfanas detectadas'**
  String get settingsPruneWarningTitle;

  /// No description provided for @settingsPruneWarningContent.
  ///
  /// In es, this message translates to:
  /// **'Activar esta opción eliminará las siguientes categorías porque no se usan en ningún libro. ¿Quieres continuar?'**
  String get settingsPruneWarningContent;

  /// No description provided for @settingsAutomationTitle.
  ///
  /// In es, this message translates to:
  /// **'Automatización'**
  String get settingsAutomationTitle;

  /// No description provided for @removeFromCollection.
  ///
  /// In es, this message translates to:
  /// **'Eliminar de la colección'**
  String get removeFromCollection;

  /// No description provided for @removeFromImprint.
  ///
  /// In es, this message translates to:
  /// **'Eliminar del sello'**
  String get removeFromImprint;

  /// No description provided for @removeFromCategory.
  ///
  /// In es, this message translates to:
  /// **'Eliminar de la categoría'**
  String get removeFromCategory;

  /// No description provided for @workEditionsEmpty.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar ediciones adicionales.'**
  String get workEditionsEmpty;

  /// No description provided for @workEditionsUseGeneral.
  ///
  /// In es, this message translates to:
  /// **'Usar metadatos generales'**
  String get workEditionsUseGeneral;

  /// Etiqueta para el número de ediciones en los resultados de búsqueda
  ///
  /// In es, this message translates to:
  /// **'{count} ed.'**
  String workEditionsCount(int count);

  /// Opción de idioma: alemán
  ///
  /// In es, this message translates to:
  /// **'Alemán'**
  String get settingsLanguageGerman;

  /// No description provided for @bulkSelectionCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 seleccionado} other{{count} seleccionados}}'**
  String bulkSelectionCount(int count);

  /// No description provided for @bulkActionEdit.
  ///
  /// In es, this message translates to:
  /// **'Editar masivamente'**
  String get bulkActionEdit;

  /// No description provided for @bulkActionDuplicate.
  ///
  /// In es, this message translates to:
  /// **'Duplicar'**
  String get bulkActionDuplicate;

  /// No description provided for @bulkActionDelete.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get bulkActionDelete;

  /// No description provided for @bulkDeleteTitle.
  ///
  /// In es, this message translates to:
  /// **'Eliminar libros'**
  String get bulkDeleteTitle;

  /// No description provided for @bulkDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar los {count} libros seleccionados? Esta acción no se puede deshacer.'**
  String bulkDeleteConfirm(int count);

  /// No description provided for @bulkEditTitle.
  ///
  /// In es, this message translates to:
  /// **'Editar {count} libros'**
  String bulkEditTitle(int count);

  /// No description provided for @bulkEditSaveSuccess.
  ///
  /// In es, this message translates to:
  /// **'Se han actualizado {count} libros'**
  String bulkEditSaveSuccess(int count);

  /// No description provided for @bulkDuplicateSuccess.
  ///
  /// In es, this message translates to:
  /// **'Se han duplicado {count} libros'**
  String bulkDuplicateSuccess(int count);

  /// No description provided for @bulkDeleteSuccess.
  ///
  /// In es, this message translates to:
  /// **'Se han eliminado {count} libros'**
  String bulkDeleteSuccess(int count);

  /// No description provided for @padlockLockedHint.
  ///
  /// In es, this message translates to:
  /// **'Campo bloqueado (sin cambios)'**
  String get padlockLockedHint;

  /// No description provided for @padlockUnlockedHint.
  ///
  /// In es, this message translates to:
  /// **'Campo desbloqueado (se aplicará a todos)'**
  String get padlockUnlockedHint;

  /// No description provided for @bulkNotesMode.
  ///
  /// In es, this message translates to:
  /// **'Modo de notas'**
  String get bulkNotesMode;

  /// No description provided for @bulkNotesModeOverwrite.
  ///
  /// In es, this message translates to:
  /// **'Reemplazar nota existente'**
  String get bulkNotesModeOverwrite;

  /// No description provided for @bulkNotesModeAppend.
  ///
  /// In es, this message translates to:
  /// **'Añadir al final de la nota'**
  String get bulkNotesModeAppend;

  /// No description provided for @bulkEditNoFieldsUnlocked.
  ///
  /// In es, this message translates to:
  /// **'Desbloquea al menos un campo para aplicar cambios'**
  String get bulkEditNoFieldsUnlocked;

  /// No description provided for @authorMultiHelpTitle.
  ///
  /// In es, this message translates to:
  /// **'Múltiples autores'**
  String get authorMultiHelpTitle;

  /// No description provided for @authorMultiHelpContent.
  ///
  /// In es, this message translates to:
  /// **'Puedes indicar múltiples autores separándolos con punto y coma (;), barra (/) o coma (,). El autocompletado te sugerirá nombres individuales para cada autor.'**
  String get authorMultiHelpContent;

  /// No description provided for @translatorMultiHelpTitle.
  ///
  /// In es, this message translates to:
  /// **'Múltiples traductores'**
  String get translatorMultiHelpTitle;

  /// No description provided for @translatorMultiHelpContent.
  ///
  /// In es, this message translates to:
  /// **'Puedes indicar múltiples traductores separándolos con punto y coma (;), barra (/) o coma (,). El autocompletado te sugerirá nombres individuales para cada traductor.'**
  String get translatorMultiHelpContent;

  /// No description provided for @narratorMultiHelpTitle.
  ///
  /// In es, this message translates to:
  /// **'Múltiples narradores'**
  String get narratorMultiHelpTitle;

  /// No description provided for @narratorMultiHelpContent.
  ///
  /// In es, this message translates to:
  /// **'Puedes indicar múltiples narradores separándolos con punto y coma (;), barra (/) o coma (,). El autocompletado te sugerirá nombres individuales para cada narrador.'**
  String get narratorMultiHelpContent;

  /// No description provided for @padlockResetTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Bloquear campo?'**
  String get padlockResetTitle;

  /// No description provided for @padlockResetContent.
  ///
  /// In es, this message translates to:
  /// **'Se perderán los cambios introducidos en este campo. ¿Deseas continuar?'**
  String get padlockResetContent;

  /// No description provided for @storageDbMoveSuccess.
  ///
  /// In es, this message translates to:
  /// **'Base de datos movida correctamente. Reiniciando la aplicación...'**
  String get storageDbMoveSuccess;

  /// No description provided for @storageDbErrorNotWritable.
  ///
  /// In es, this message translates to:
  /// **'No se puede escribir en la carpeta seleccionada. Prueba con otra ubicación.'**
  String get storageDbErrorNotWritable;

  /// No description provided for @storageDbErrorNeedsAllFiles.
  ///
  /// In es, this message translates to:
  /// **'No se puede escribir en la carpeta seleccionada. En Android 11 o superior, activa «Acceso a todos los archivos» en los ajustes de almacenamiento para usar carpetas externas.'**
  String get storageDbErrorNeedsAllFiles;

  /// No description provided for @storageDbErrorSameFolder.
  ///
  /// In es, this message translates to:
  /// **'La base de datos ya está en la carpeta seleccionada.'**
  String get storageDbErrorSameFolder;

  /// No description provided for @storageDbErrorSourceMissing.
  ///
  /// In es, this message translates to:
  /// **'No se ha encontrado el archivo de la base de datos actual.'**
  String get storageDbErrorSourceMissing;

  /// No description provided for @storageDbErrorCloseFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cerrar la base de datos de forma segura. No se ha movido nada; inténtalo de nuevo.'**
  String get storageDbErrorCloseFailed;

  /// No description provided for @storageDbErrorCopyFailed.
  ///
  /// In es, this message translates to:
  /// **'Error al copiar la base de datos. Tus datos no han cambiado. Reiniciando la aplicación...'**
  String get storageDbErrorCopyFailed;

  /// Snackbar tras mover las portadas a otra carpeta
  ///
  /// In es, this message translates to:
  /// **'Portadas movidas: {count}'**
  String storageCoversMoved(int count);

  /// No description provided for @dbMissingTitle.
  ///
  /// In es, this message translates to:
  /// **'Biblioteca no encontrada'**
  String get dbMissingTitle;

  /// Pantalla de recuperación cuando no existe la base de datos en la carpeta personalizada
  ///
  /// In es, this message translates to:
  /// **'No se encontró la base de datos de la biblioteca en la carpeta personalizada:\n{path}\n\nSi está en un almacenamiento extraíble, conéctalo y reintenta. También puedes volver a la ubicación predeterminada; allí se abrirá la biblioteca existente o se creará una vacía.'**
  String dbMissingBody(String path);

  /// No description provided for @dbMissingUseDefault.
  ///
  /// In es, this message translates to:
  /// **'Usar ubicación predeterminada'**
  String get dbMissingUseDefault;

  /// No description provided for @bookFormFinishDateRequired.
  ///
  /// In es, this message translates to:
  /// **'La fecha de finalización es obligatoria cuando el libro está marcado como Leído'**
  String get bookFormFinishDateRequired;

  /// No description provided for @ownershipEventDeleteConfirm.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar esta entrada del historial de propiedad?'**
  String get ownershipEventDeleteConfirm;

  /// No description provided for @mediaTypeReading.
  ///
  /// In es, this message translates to:
  /// **'Lectura'**
  String get mediaTypeReading;

  /// No description provided for @mediaTypeAudio.
  ///
  /// In es, this message translates to:
  /// **'Audio'**
  String get mediaTypeAudio;

  /// No description provided for @mediaTypeBoth.
  ///
  /// In es, this message translates to:
  /// **'Ambos'**
  String get mediaTypeBoth;

  /// No description provided for @fieldNarrator.
  ///
  /// In es, this message translates to:
  /// **'Narrador'**
  String get fieldNarrator;

  /// No description provided for @fieldPlatform.
  ///
  /// In es, this message translates to:
  /// **'Plataforma'**
  String get fieldPlatform;

  /// No description provided for @fieldDuration.
  ///
  /// In es, this message translates to:
  /// **'Duración total'**
  String get fieldDuration;

  /// No description provided for @fieldAudioPosition.
  ///
  /// In es, this message translates to:
  /// **'Posición actual'**
  String get fieldAudioPosition;

  /// No description provided for @durationInvalid.
  ///
  /// In es, this message translates to:
  /// **'Usa hh:mm o un número de horas'**
  String get durationInvalid;

  /// No description provided for @audioPositionBeyondDuration.
  ///
  /// In es, this message translates to:
  /// **'La posición supera la duración total'**
  String get audioPositionBeyondDuration;

  /// No description provided for @audioProgressTitle.
  ///
  /// In es, this message translates to:
  /// **'Progreso de escucha'**
  String get audioProgressTitle;

  /// No description provided for @audioDurationMissing.
  ///
  /// In es, this message translates to:
  /// **'Indica la duración total en la ficha del libro para registrar el progreso'**
  String get audioDurationMissing;

  /// Listening progress (h:mm of total)
  ///
  /// In es, this message translates to:
  /// **'{current} / {total} · {percent}%'**
  String audioProgress(String current, String total, String percent);

  /// No description provided for @fieldAudioPublisher.
  ///
  /// In es, this message translates to:
  /// **'Editorial del audio'**
  String get fieldAudioPublisher;

  /// No description provided for @fieldAudioIdentifier.
  ///
  /// In es, this message translates to:
  /// **'ISBN / ASIN del audio'**
  String get fieldAudioIdentifier;

  /// No description provided for @mixedStartTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Dónde empiezas?'**
  String get mixedStartTitle;

  /// No description provided for @mixedStartPage.
  ///
  /// In es, this message translates to:
  /// **'Página de inicio'**
  String get mixedStartPage;

  /// No description provided for @mixedStartPosition.
  ///
  /// In es, this message translates to:
  /// **'Posición de inicio'**
  String get mixedStartPosition;

  /// No description provided for @mixedLastAudio.
  ///
  /// In es, this message translates to:
  /// **'Último audio: {position}'**
  String mixedLastAudio(String position);

  /// No description provided for @mixedLastPage.
  ///
  /// In es, this message translates to:
  /// **'Última página leída: {page}'**
  String mixedLastPage(String page);

  /// No description provided for @mixedOverlapWarning.
  ///
  /// In es, this message translates to:
  /// **'Empiezas antes de donde lo dejaste en este medio: ese tramo se contará una sola vez.'**
  String get mixedOverlapWarning;

  /// No description provided for @mixedSkip.
  ///
  /// In es, this message translates to:
  /// **'Seguir donde lo dejé'**
  String get mixedSkip;

  /// No description provided for @mixedContinue.
  ///
  /// In es, this message translates to:
  /// **'Continuar'**
  String get mixedContinue;

  /// No description provided for @mixedInvalidPage.
  ///
  /// In es, this message translates to:
  /// **'Introduce una página válida'**
  String get mixedInvalidPage;

  /// No description provided for @mixedSuggested.
  ///
  /// In es, this message translates to:
  /// **'Estimación según las secciones'**
  String get mixedSuggested;

  /// No description provided for @audioAnchorStart.
  ///
  /// In es, this message translates to:
  /// **'Inicio en audio'**
  String get audioAnchorStart;

  /// No description provided for @audioAnchorEnd.
  ///
  /// In es, this message translates to:
  /// **'Fin en audio'**
  String get audioAnchorEnd;

  /// No description provided for @audioAnchorMarker.
  ///
  /// In es, this message translates to:
  /// **'Posición en audio'**
  String get audioAnchorMarker;

  /// No description provided for @audioSectionStart.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get audioSectionStart;

  /// No description provided for @audioSectionEnd.
  ///
  /// In es, this message translates to:
  /// **'Fin'**
  String get audioSectionEnd;

  /// No description provided for @audioSectionsButton.
  ///
  /// In es, this message translates to:
  /// **'Secciones'**
  String get audioSectionsButton;

  /// No description provided for @fieldMediaType.
  ///
  /// In es, this message translates to:
  /// **'Tipo de medio'**
  String get fieldMediaType;

  /// No description provided for @statsListeningTitle.
  ///
  /// In es, this message translates to:
  /// **'ESCUCHA'**
  String get statsListeningTitle;

  /// No description provided for @statsListeningSub.
  ///
  /// In es, this message translates to:
  /// **'tiempo escuchado'**
  String get statsListeningSub;

  /// No description provided for @statsDailyListeningTitle.
  ///
  /// In es, this message translates to:
  /// **'ESCUCHA DIARIA'**
  String get statsDailyListeningTitle;

  /// No description provided for @statsOptListeningTitle.
  ///
  /// In es, this message translates to:
  /// **'Tiempo escuchado'**
  String get statsOptListeningTitle;

  /// No description provided for @statsOptListeningSub.
  ///
  /// In es, this message translates to:
  /// **'Total de horas de audiolibro escuchadas'**
  String get statsOptListeningSub;

  /// No description provided for @statsOptDailyListeningTitle.
  ///
  /// In es, this message translates to:
  /// **'Escucha diaria'**
  String get statsOptDailyListeningTitle;

  /// No description provided for @statsOptDailyListeningSub.
  ///
  /// In es, this message translates to:
  /// **'Horas escuchadas por día'**
  String get statsOptDailyListeningSub;

  /// No description provided for @statsGoalTypeListening.
  ///
  /// In es, this message translates to:
  /// **'Horas escuchadas'**
  String get statsGoalTypeListening;

  /// No description provided for @statsGoalTargetTimeLabel.
  ///
  /// In es, this message translates to:
  /// **'Objetivo (hh:mm o horas)'**
  String get statsGoalTargetTimeLabel;

  /// Listening goal: time still to listen
  ///
  /// In es, this message translates to:
  /// **'Faltan {time}'**
  String statsGoalRemainingTime(String time);

  /// No description provided for @statsHeatmapTitle.
  ///
  /// In es, this message translates to:
  /// **'ACTIVIDAD'**
  String get statsHeatmapTitle;

  /// No description provided for @statsOptHeatmapTitle.
  ///
  /// In es, this message translates to:
  /// **'Mapa de actividad'**
  String get statsOptHeatmapTitle;

  /// No description provided for @statsOptHeatmapSub.
  ///
  /// In es, this message translates to:
  /// **'Calendario de días de lectura y escucha'**
  String get statsOptHeatmapSub;

  /// No description provided for @statsHeatmapAll.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get statsHeatmapAll;

  /// No description provided for @statsHeatmapPages.
  ///
  /// In es, this message translates to:
  /// **'Páginas'**
  String get statsHeatmapPages;

  /// No description provided for @statsHeatmapListening.
  ///
  /// In es, this message translates to:
  /// **'Escucha'**
  String get statsHeatmapListening;

  /// No description provided for @statsHeatmapActiveDays.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 día activo} other{{count} días activos}}'**
  String statsHeatmapActiveDays(int count);

  /// No description provided for @statsRangeAllTime.
  ///
  /// In es, this message translates to:
  /// **'Desde siempre'**
  String get statsRangeAllTime;

  /// No description provided for @statsRangeThisMonth.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get statsRangeThisMonth;

  /// No description provided for @statsRangeLast3Months.
  ///
  /// In es, this message translates to:
  /// **'Últimos 3 meses'**
  String get statsRangeLast3Months;

  /// No description provided for @statsRangeThisYear.
  ///
  /// In es, this message translates to:
  /// **'Este año'**
  String get statsRangeThisYear;

  /// No description provided for @statsRangeLast3Years.
  ///
  /// In es, this message translates to:
  /// **'Últimos 3 años'**
  String get statsRangeLast3Years;

  /// No description provided for @statsAvgPagesSubRead.
  ///
  /// In es, this message translates to:
  /// **'páginas por libro leído'**
  String get statsAvgPagesSubRead;

  /// No description provided for @statsBooksReadTitle.
  ///
  /// In es, this message translates to:
  /// **'LIBROS LEÍDOS'**
  String get statsBooksReadTitle;

  /// No description provided for @statsBooksReadSub.
  ///
  /// In es, this message translates to:
  /// **'lecturas terminadas'**
  String get statsBooksReadSub;

  /// No description provided for @statsOptBooksReadTitle.
  ///
  /// In es, this message translates to:
  /// **'Libros leídos'**
  String get statsOptBooksReadTitle;

  /// No description provided for @statsOptBooksReadSub.
  ///
  /// In es, this message translates to:
  /// **'Lecturas terminadas en un periodo'**
  String get statsOptBooksReadSub;

  /// No description provided for @statsHeatmapScale.
  ///
  /// In es, this message translates to:
  /// **'Umbral de intensidad'**
  String get statsHeatmapScale;

  /// No description provided for @statsHeatmapScalePages.
  ///
  /// In es, this message translates to:
  /// **'Páginas al día para el máximo'**
  String get statsHeatmapScalePages;

  /// No description provided for @statsHeatmapScaleListening.
  ///
  /// In es, this message translates to:
  /// **'Escucha al día para el máximo'**
  String get statsHeatmapScaleListening;

  /// No description provided for @statsHeatmapScaleAutoHint.
  ///
  /// In es, this message translates to:
  /// **'Automático'**
  String get statsHeatmapScaleAutoHint;

  /// No description provided for @statsHeatmapScaleHelp.
  ///
  /// In es, this message translates to:
  /// **'Vacío: el día más activo marca el máximo. La escala es logarítmica, así que los días normales siguen viéndose aunque haya uno excepcional.'**
  String get statsHeatmapScaleHelp;

  /// No description provided for @settingsLanguageChinese.
  ///
  /// In es, this message translates to:
  /// **'Chino simplificado'**
  String get settingsLanguageChinese;

  /// No description provided for @onboardingSkip.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get onboardingSkip;

  /// No description provided for @onboardingWelcomeBody.
  ///
  /// In es, this message translates to:
  /// **'Todo se guarda en tu dispositivo, sin cuentas ni anuncios. En unos pasos puedes traer tu biblioteca y dejar la app a tu gusto.'**
  String get onboardingWelcomeBody;

  /// No description provided for @onboardingLibraryTitle.
  ///
  /// In es, this message translates to:
  /// **'Trae tu biblioteca'**
  String get onboardingLibraryTitle;

  /// No description provided for @onboardingLibraryText.
  ///
  /// In es, this message translates to:
  /// **'Importa desde otra app o restaura una copia de Openshelf. También puedes empezar con la biblioteca vacía.'**
  String get onboardingLibraryText;

  /// No description provided for @onboardingLibraryEmpty.
  ///
  /// In es, this message translates to:
  /// **'Tu biblioteca está vacía. Puedes añadir libros más tarde escaneando o buscando.'**
  String get onboardingLibraryEmpty;

  /// No description provided for @onboardingLibraryCount.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{Tu biblioteca tiene 1 libro} other{Tu biblioteca tiene {count} libros}}'**
  String onboardingLibraryCount(int count);

  /// No description provided for @onboardingSourcesTitle.
  ///
  /// In es, this message translates to:
  /// **'Dónde busca los libros'**
  String get onboardingSourcesTitle;

  /// No description provided for @onboardingSourcesText.
  ///
  /// In es, this message translates to:
  /// **'Al escanear o buscar un libro, Openshelf consulta estas fuentes abiertas. Puedes activarlas, desactivarlas y ordenarlas en Ajustes.'**
  String get onboardingSourcesText;

  /// No description provided for @onboardingSourceOpenLibrary.
  ///
  /// In es, this message translates to:
  /// **'Catálogo abierto de Internet Archive. Es la fuente principal y no necesita configuración.'**
  String get onboardingSourceOpenLibrary;

  /// No description provided for @onboardingSourceGoogleBooks.
  ///
  /// In es, this message translates to:
  /// **'Amplía la cobertura. Funciona mejor con tu propia clave gratuita, que es opcional.'**
  String get onboardingSourceGoogleBooks;

  /// No description provided for @onboardingSourceInventaire.
  ///
  /// In es, this message translates to:
  /// **'Base de datos libre y colaborativa, basada en Wikidata.'**
  String get onboardingSourceInventaire;

  /// No description provided for @onboardingAppearanceTitle.
  ///
  /// In es, this message translates to:
  /// **'Idioma y tema'**
  String get onboardingAppearanceTitle;

  /// No description provided for @onboardingAppearanceText.
  ///
  /// In es, this message translates to:
  /// **'Elige cómo quieres ver la app. Puedes cambiarlo cuando quieras.'**
  String get onboardingAppearanceText;

  /// No description provided for @onboardingDoneTitle.
  ///
  /// In es, this message translates to:
  /// **'Todo listo'**
  String get onboardingDoneTitle;

  /// No description provided for @onboardingDoneText.
  ///
  /// In es, this message translates to:
  /// **'Puedes cambiar todo esto cuando quieras en Ajustes.'**
  String get onboardingDoneText;

  /// No description provided for @onboardingTipsSwitch.
  ///
  /// In es, this message translates to:
  /// **'Mostrar consejos al usar la app'**
  String get onboardingTipsSwitch;

  /// No description provided for @onboardingTipsSwitchSub.
  ///
  /// In es, this message translates to:
  /// **'Breves avisos la primera vez que abras cada pantalla.'**
  String get onboardingTipsSwitchSub;

  /// No description provided for @tipLibraryAddTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir libros'**
  String get tipLibraryAddTitle;

  /// No description provided for @tipLibraryAddText.
  ///
  /// In es, this message translates to:
  /// **'Escanea un código de barras, busca por título o ISBN, o repasa tu historial de búsquedas.'**
  String get tipLibraryAddText;

  /// No description provided for @tipLibrarySearchTitle.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda'**
  String get tipLibrarySearchTitle;

  /// No description provided for @tipLibrarySearchText.
  ///
  /// In es, this message translates to:
  /// **'Escribe para encontrar libros por título, autor o ISBN. Arriba eliges el modo: básica, avanzada o booleana.'**
  String get tipLibrarySearchText;

  /// No description provided for @tipLibrarySelectTitle.
  ///
  /// In es, this message translates to:
  /// **'Selección múltiple'**
  String get tipLibrarySelectTitle;

  /// No description provided for @tipLibrarySelectText.
  ///
  /// In es, this message translates to:
  /// **'Mantén pulsado un libro para seleccionar varios y duplicarlos, borrarlos o editarlos a la vez.'**
  String get tipLibrarySelectText;

  /// No description provided for @tipDetailProgressTitle.
  ///
  /// In es, this message translates to:
  /// **'Registrar el progreso'**
  String get tipDetailProgressTitle;

  /// No description provided for @tipDetailProgressText.
  ///
  /// In es, this message translates to:
  /// **'Toca aquí para anotar hasta dónde has leído o escuchado. Cada avance queda en el historial y en las estadísticas.'**
  String get tipDetailProgressText;

  /// No description provided for @tipDetailSectionsTitle.
  ///
  /// In es, this message translates to:
  /// **'Secciones y marcadores'**
  String get tipDetailSectionsTitle;

  /// No description provided for @tipDetailSectionsText.
  ///
  /// In es, this message translates to:
  /// **'Aquí ves el progreso de cada sección y los marcadores del libro. Toca una sección para seguir leyendo en ella.'**
  String get tipDetailSectionsText;

  /// No description provided for @tipDetailRereadsTitle.
  ///
  /// In es, this message translates to:
  /// **'Relecturas e historial'**
  String get tipDetailRereadsTitle;

  /// No description provided for @tipDetailRereadsText.
  ///
  /// In es, this message translates to:
  /// **'En Detalles puedes empezar una relectura, completa o solo de algunas secciones, y consultar el historial de lecturas y de propiedad.'**
  String get tipDetailRereadsText;

  /// No description provided for @tipFormMediaTitle.
  ///
  /// In es, this message translates to:
  /// **'Formato y medio'**
  String get tipFormMediaTitle;

  /// No description provided for @tipFormMediaText.
  ///
  /// In es, this message translates to:
  /// **'Indica si el libro es para leer, escuchar o ambas cosas. El formato físico se elige justo debajo.'**
  String get tipFormMediaText;

  /// No description provided for @tipFormPaginationTitle.
  ///
  /// In es, this message translates to:
  /// **'Paginación avanzada'**
  String get tipFormPaginationTitle;

  /// No description provided for @tipFormPaginationText.
  ///
  /// In es, this message translates to:
  /// **'Divide el libro en secciones con su propia numeración (romanos, arábigos) y añade marcadores para seguir el progreso por partes.'**
  String get tipFormPaginationText;

  /// No description provided for @tipFormImprintsTitle.
  ///
  /// In es, this message translates to:
  /// **'Sellos y colecciones'**
  String get tipFormImprintsTitle;

  /// No description provided for @tipFormImprintsText.
  ///
  /// In es, this message translates to:
  /// **'En Detalles asignas el sello editorial, las colecciones y las categorías del libro.'**
  String get tipFormImprintsText;

  /// No description provided for @tipShelvesSmartTitle.
  ///
  /// In es, this message translates to:
  /// **'Estanterías inteligentes'**
  String get tipShelvesSmartTitle;

  /// No description provided for @tipShelvesSmartText.
  ///
  /// In es, this message translates to:
  /// **'Crea estanterías a partir de filtros: se actualizan solas cuando añades libros que encajan.'**
  String get tipShelvesSmartText;

  /// No description provided for @tipShelvesCategoriesTitle.
  ///
  /// In es, this message translates to:
  /// **'Categorías, sellos y colecciones'**
  String get tipShelvesCategoriesTitle;

  /// No description provided for @tipShelvesCategoriesText.
  ///
  /// In es, this message translates to:
  /// **'Desde aquí gestionas tus categorías, los sellos editoriales que curas y tus colecciones.'**
  String get tipShelvesCategoriesText;

  /// No description provided for @tipStatsAddTitle.
  ///
  /// In es, this message translates to:
  /// **'Añadir widgets'**
  String get tipStatsAddTitle;

  /// No description provided for @tipStatsAddText.
  ///
  /// In es, this message translates to:
  /// **'Elige qué estadísticas ver: páginas, rachas, metas, mapa de actividad y más.'**
  String get tipStatsAddText;

  /// No description provided for @tipStatsArrangeTitle.
  ///
  /// In es, this message translates to:
  /// **'Organizar'**
  String get tipStatsArrangeTitle;

  /// No description provided for @tipStatsArrangeText.
  ///
  /// In es, this message translates to:
  /// **'Toca aquí para mover, redimensionar o quitar widgets. Vuelve a tocar para terminar.'**
  String get tipStatsArrangeText;

  /// No description provided for @tipStatsConfigureTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustar cada widget'**
  String get tipStatsConfigureTitle;

  /// No description provided for @tipStatsConfigureText.
  ///
  /// In es, this message translates to:
  /// **'Algunos widgets tienen un menú ⋮ para elegir el periodo, lo que miden o su umbral. Las metas se editan tocándolas.'**
  String get tipStatsConfigureText;

  /// No description provided for @tipNext.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get tipNext;

  /// No description provided for @tipDone.
  ///
  /// In es, this message translates to:
  /// **'Entendido'**
  String get tipDone;

  /// No description provided for @tipSkipAll.
  ///
  /// In es, this message translates to:
  /// **'Omitir consejos'**
  String get tipSkipAll;

  /// No description provided for @settingsShowTipsAgain.
  ///
  /// In es, this message translates to:
  /// **'Mostrar consejos de nuevo'**
  String get settingsShowTipsAgain;

  /// No description provided for @settingsShowTipsAgainSub.
  ///
  /// In es, this message translates to:
  /// **'Vuelve a mostrar los avisos de cada pantalla'**
  String get settingsShowTipsAgainSub;

  /// No description provided for @settingsTipsReset.
  ///
  /// In es, this message translates to:
  /// **'Los consejos volverán a aparecer al abrir cada pantalla'**
  String get settingsTipsReset;

  /// No description provided for @tipLibrarySortTitle.
  ///
  /// In es, this message translates to:
  /// **'Ordenar'**
  String get tipLibrarySortTitle;

  /// No description provided for @tipLibrarySortText.
  ///
  /// In es, this message translates to:
  /// **'Elige cómo se ordena la biblioteca. Arrastra los criterios para fijar su prioridad y cambia el sentido de cada uno.'**
  String get tipLibrarySortText;

  /// No description provided for @tipLibrarySettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de vista'**
  String get tipLibrarySettingsTitle;

  /// No description provided for @tipLibrarySettingsText.
  ///
  /// In es, this message translates to:
  /// **'Aquí decides qué muestra cada libro en la biblioteca. Vamos a verlo.'**
  String get tipLibrarySettingsText;

  /// No description provided for @tipDisplayFieldsTitle.
  ///
  /// In es, this message translates to:
  /// **'Campos de cada libro'**
  String get tipDisplayFieldsTitle;

  /// No description provided for @tipDisplayFieldsText.
  ///
  /// In es, this message translates to:
  /// **'Activa los datos que quieres ver en cada libro y arrástralos por el asa para cambiar su orden.'**
  String get tipDisplayFieldsText;

  /// No description provided for @tipDisplayAppSettingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de la app'**
  String get tipDisplayAppSettingsTitle;

  /// No description provided for @tipDisplayAppSettingsText.
  ///
  /// In es, this message translates to:
  /// **'Este botón lleva a todos los ajustes: apariencia, búsqueda, almacenamiento, importación y copias de seguridad.'**
  String get tipDisplayAppSettingsText;

  /// No description provided for @tipLibrarySearchAdvancedTitle.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda avanzada'**
  String get tipLibrarySearchAdvancedTitle;

  /// No description provided for @tipLibrarySearchAdvancedText.
  ///
  /// In es, this message translates to:
  /// **'Busca por campos concretos (título, autor, editorial, ISBN, idioma, notas o fechas de lectura) y filtra en sus pestañas por estado, formato y medio, sello, categoría o colección.'**
  String get tipLibrarySearchAdvancedText;

  /// No description provided for @tipLibrarySearchBooleanTitle.
  ///
  /// In es, this message translates to:
  /// **'Búsqueda booleana'**
  String get tipLibrarySearchBooleanTitle;

  /// No description provided for @tipLibrarySearchBooleanText.
  ///
  /// In es, this message translates to:
  /// **'Encadena condiciones sobre cualquier campo y elige cómo se combinan, para lo que los filtros no alcanzan. Una búsqueda con filtros se puede guardar como estantería.'**
  String get tipLibrarySearchBooleanText;

  /// No description provided for @whatsNewTitle.
  ///
  /// In es, this message translates to:
  /// **'Novedades'**
  String get whatsNewTitle;

  /// No description provided for @whatsNewVersion.
  ///
  /// In es, this message translates to:
  /// **'Versión {version}'**
  String whatsNewVersion(String version);

  /// No description provided for @whatsNewFullNotes.
  ///
  /// In es, this message translates to:
  /// **'Las notas completas de cada versión están en la página de releases de Openshelf en GitHub.'**
  String get whatsNewFullNotes;

  /// No description provided for @whatsNewShowTips.
  ///
  /// In es, this message translates to:
  /// **'Ver consejos por la app'**
  String get whatsNewShowTips;

  /// No description provided for @whatsNewClose.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get whatsNewClose;

  /// No description provided for @whatsNew16AudioTitle.
  ///
  /// In es, this message translates to:
  /// **'Audiolibros y modo mixto'**
  String get whatsNew16AudioTitle;

  /// No description provided for @whatsNew16AudioText.
  ///
  /// In es, this message translates to:
  /// **'Registra libros en papel, en audio o en ambos. El progreso mixto combina páginas y tiempo, con un segmento para cada medio.'**
  String get whatsNew16AudioText;

  /// No description provided for @whatsNew16ListeningTitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas de escucha'**
  String get whatsNew16ListeningTitle;

  /// No description provided for @whatsNew16ListeningText.
  ///
  /// In es, this message translates to:
  /// **'Tiempo escuchado, un mapa de actividad y objetivos de escucha junto a los de lectura.'**
  String get whatsNew16ListeningText;

  /// No description provided for @whatsNew16RereadsTitle.
  ///
  /// In es, this message translates to:
  /// **'Relecturas por secciones'**
  String get whatsNew16RereadsTitle;

  /// No description provided for @whatsNew16RereadsText.
  ///
  /// In es, this message translates to:
  /// **'Las relecturas funcionan también por secciones, y el historial separa las páginas leídas del tiempo escuchado.'**
  String get whatsNew16RereadsText;

  /// No description provided for @whatsNew16FiltersTitle.
  ///
  /// In es, this message translates to:
  /// **'Filtrar por medio'**
  String get whatsNew16FiltersTitle;

  /// No description provided for @whatsNew16FiltersText.
  ///
  /// In es, this message translates to:
  /// **'La búsqueda avanzada y las estanterías inteligentes filtran por papel, audio o mixto.'**
  String get whatsNew16FiltersText;

  /// No description provided for @whatsNew16CropTitle.
  ///
  /// In es, this message translates to:
  /// **'Recorte 2:3'**
  String get whatsNew16CropTitle;

  /// No description provided for @whatsNew16CropText.
  ///
  /// In es, this message translates to:
  /// **'Nuevo formato vertical 2:3 al recortar portadas.'**
  String get whatsNew16CropText;

  /// No description provided for @whatsNew17TipsTitle.
  ///
  /// In es, this message translates to:
  /// **'Consejos por la app'**
  String get whatsNew17TipsTitle;

  /// No description provided for @whatsNew17TipsText.
  ///
  /// In es, this message translates to:
  /// **'Cada pantalla puede explicar sus controles la primera vez que la abres. Actívalos aquí abajo o desde Ajustes.'**
  String get whatsNew17TipsText;

  /// No description provided for @whatsNew17StatsTitle.
  ///
  /// In es, this message translates to:
  /// **'Estadísticas por periodo'**
  String get whatsNew17StatsTitle;

  /// No description provided for @whatsNew17StatsText.
  ///
  /// In es, this message translates to:
  /// **'Los widgets de páginas y de media de páginas eligen su periodo, hay un nuevo widget de libros leídos y el mapa de actividad tiene un umbral configurable.'**
  String get whatsNew17StatsText;

  /// No description provided for @whatsNew17ChineseTitle.
  ///
  /// In es, this message translates to:
  /// **'Chino simplificado'**
  String get whatsNew17ChineseTitle;

  /// No description provided for @whatsNew17ChineseText.
  ///
  /// In es, this message translates to:
  /// **'Openshelf ya está en chino simplificado, y lo que falte por traducir en cualquier idioma aparece en inglés.'**
  String get whatsNew17ChineseText;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'be',
    'ca',
    'de',
    'en',
    'es',
    'et',
    'fr',
    'it',
    'ja',
    'pt',
    'ro',
    'ru',
    'tr',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'be':
      return AppLocalizationsBe();
    case 'ca':
      return AppLocalizationsCa();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
