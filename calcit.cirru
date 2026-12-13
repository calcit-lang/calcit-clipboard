
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |clipboard
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'clipboard.test/main!) (:mode :native) (:reload-fn 'clipboard.test/reload!) (:target :native)
      :feature-policy $ {}
      :modules $ []
      :type-slots $ {}
  :files $ {}
    'clipboard.core $ %{} 'FileEntry
      :defs $ {}
        'copy! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn copy! (content)
            &call-dylib-edn (get-dylib-path |/dylibs/libclipboard) |copy content
            , &unit
          :examples $ []
          :schema $ quote $ Fn String (-> Unit)
        'paste! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn paste! ()
            decode-map-as
              &call-dylib-edn (get-dylib-path |/dylibs/libclipboard) |paste
              , 'String
          :examples $ []
          :schema $ quote $ Fn (-> String)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns clipboard.core
          :require
            clipboard.$meta :refer $ calcit-dirname
            clipboard.util :refer $ get-dylib-path
    'clipboard.test $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! () (run-tests)
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! () &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit)
        'run-tests $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn run-tests () (println "|%%%% test for clipboard")
            if
              = |1 $ .unwrap-or (get-env |CALCIT_CLIPBOARD_TEST) |
              let
                  original $ paste!
                let
                    expected $ str $ range 100
                  copy! expected
                  match (try-paste!)
                    (:ok actual)
                      do (copy! original) (assert= actual expected)
                    (:err err)
                      do (copy! original) (raise err)
                  println "|clipboard roundtrip passed"
              println "|clipboard integration test skipped; set CALCIT_CLIPBOARD_TEST=1 to run"
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io)
        'try-paste! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn try-paste! ()
            let
                reply $ decode-map-as
                  &call-dylib-edn (get-dylib-path |/dylibs/libclipboard) |try_paste
                  Map Tag String
              match (.get reply :ok)
                (:some text) (Result :ok text)
                (:none)
                  Result :err $ .unwrap-or (.get reply :err) "|clipboard read failed"
          :examples $ []
          :schema $ quote $ Fn
            -> $ Result String String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns clipboard.test
          :require
            clipboard.core :refer $ copy! paste!
            clipboard.util :refer $ get-dylib-path
    'clipboard.util $ %{} 'FileEntry
      :defs $ {}
        'get-dylib-ext $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defmacro get-dylib-ext ()
            match (&get-os) (:macos |.dylib) (:windows |.dll) (_ |.so)
          :examples $ []
          :schema $ quote $ Macro
            -> $ Expr String
            :capabilities :platform-read
        'get-dylib-path $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn get-dylib-path (p)
            str (or-current-path calcit-dirname) p $ get-dylib-ext
          :examples $ []
          :schema $ quote $ Fn String (-> String)
        'or-current-path $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn or-current-path (p)
            if (blank? p) |. p
          :examples $ []
          :schema $ quote $ Fn String (-> String)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns clipboard.util
          :require $ clipboard.$meta :refer $ calcit-dirname calcit-filename
