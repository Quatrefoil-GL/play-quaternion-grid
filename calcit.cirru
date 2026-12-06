
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |touch-control/ |pointed-prompt/ |quatrefoil/ |quaternion/ |js-ffi/
      :type-slots $ {}
  :files $ {}
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'ControlBranch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct ControlBranch
            :cursor $ List Tag
            :data $ Map Tag GridControlValue
          :examples $ []
          :schema $ quote StructDef
        'ControlTree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct ControlTree
            :children $ Map Tag ControlTree
            :data $ Option $ Map Tag GridControlValue
          :examples $ []
          :schema $ quote StructDef
        'CubePoint $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct CubePoint (:position quaternion.core/Quaternion) (:color Number)
          :examples $ []
          :schema $ quote StructDef
        'GridControlValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion GridControlValue Number Tag (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'GridControls $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct GridControls (:a Number) (:b Number) (:c Number)
          :examples $ []
          :schema $ quote StructDef
        'MaterialValue $ %{} 'CodeEntry
          :doc "|本示例材质 Map 中的实际值域：种类 Tag、数值颜色/透明度、Bool 开关；不代表库的全部材质 API。"
          :code $ quote $ defunion MaterialValue Tag Number Bool
          :examples $ []
          :schema $ quote UnionDef
        'SceneChild $ %{} 'CodeEntry (:doc "|本示例 join-children 使用的两种真实节点：Component 或 Shape。")
          :code $ quote $ defunion SceneChild quatrefoil.schema/Component quatrefoil.schema/Shape
          :examples $ []
          :schema $ quote UnionDef
        'VectorControls $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct VectorControls
            :a $ List Number
            :times Number
          :examples $ []
          :schema $ quote StructDef
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (store)
            let
                cursor $ []
                state $ .unwrap-or (:data store)
                  {} $ :tab :field
                tab $ decode-map-as
                  .unwrap $ get state :tab
                  , 'Tag
                scaled 0.02
              scene ({})
                group
                  {}
                    :scale $ [] scaled scaled scaled
                    :position $ [] -0.5 1.2 -0.6
                  comp-tabs tab $ fn (t d!)
                    hint-fn $ Fn Tag
                      Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                      -> Unit
                    d! cursor $ assoc state :tab t
                  match tab
                    :grid $ comp-grid-play $ read-control-branch store :grid-play
                      {} (:a 12) (:b 0.045) (:c 0)
                    :field $ comp-field-play $ read-control-branch store :field-play
                      {}
                        :a $ [] 0 0
                        :times 0
                    :trail $ comp-trail-play $ read-control-branch store :trail-play
                      {}
                        :a $ [] 0 0
                        :times 0
                    _ $ text $ {} (:depth 0.5) (:size 4) (:material material-object)
                      :text $ str "|Unknown tab " tab
                      :position $ [] 0 0 0
                      :rotation $ [] 0 0 0
                      :scale $ [] 1 1 1
                  ambient-light $ {} (:color 0x666666) (:intensity 4)
                  point-light $ {} (:color 0xffffff) (:intensity 0.4) (:distance 200)
                    :position $ [] 20 40 50
                  ; point-light $ {} (:color 0xffffff) (:intensity 5) (:distance 200)
                    :position $ [] 0 60 0
          :examples $ []
          :schema $ quote $ Fn ControlTree (-> quatrefoil.schema/Component) (:features :js-ffi)
        'comp-field-play $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-field-play (states)
            let
                cursor $ :cursor states
                state $ :data states
                controls $ decode-map-as state app.comp.container/VectorControls
                a $ :a controls
                times $ floor $ :times controls
                q $ quaternion
                  .unwrap $ nth a 1
                  .unwrap $ nth a 0
                  , 0 0
              group ({})
                point-light $ {} (:color 0xffff55) (:intensity 2) (:distance 200)
                  :position $ [] -10 20 0
                group
                  {} $ :position $ [] 30 0 0
                  comp-value
                    {} (:speed 0.5) (:color 0xccaaff) (:show-text? true) (:label |times) (:fract-length 1)
                      :value $ :times controls
                      :position $ [] 40 10 0
                      :bound $ [] 0 100
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      d! cursor $ assoc state :times v
                  comp-value
                    {} (:speed 0.05) (:color 0xccaaff) (:show-text? true) (:label |x)
                      :value $
                        first a
                        , .unwrap
                      :position $ [] 20 10 0
                      :bound $ [] -20 20
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      d! cursor $ assoc state :a $ [] v
                        (last a) .unwrap
                  comp-value
                    {} (:speed 0.05) (:color 0xccaaff) (:show-text? true) (:label |w)
                      :value $
                        last a
                        , .unwrap
                      :position $ [] 28 10 0
                      :bound $ [] -20 20
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      d! cursor $ assoc state :a $ []
                          first a
                          , .unwrap
                        , v
                  comp-value
                    {} (:speed 0.02) (:color 0xccaaff) (:show-text? true) (:label |angle)
                      :value $ js/Math.atan2
                          nth a 1
                          , .unwrap
                        (nth a 0) .unwrap
                      :position $ [] 30 20 0
                      :bound $ [] -20 20
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      let
                          length $ q-length q
                        d! cursor $ assoc state :a $ []
                          * length $ cos v
                          * length $ sin v
                sphere $ {} (:radius 1)
                  :position $ [] 0 0 0
                  :rotation $ [] 0 0 0
                  :scale $ [] 1 1 1
                  :material material-object
                quatrefoil.alias/create-element :group ({})
                  -> (make-cube-points 3 4)
                    map $ fn (p)
                      sphere $ {} (:radius 0.8) (:width-segments 6) (:height-segments 6)
                        :position $ q-position $ rotate-times (:position p) q times
                        :material $ assoc material-object :color $ :color p
          :examples $ []
          :schema $ quote $ Fn ControlBranch (-> quatrefoil.schema/Shape) (:features :js-ffi)
        'comp-grid-play $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-grid-play (states)
            let
                cursor $ :cursor states
                state $ :data states
                controls $ decode-map-as state app.comp.container/GridControls
                a $ :a controls
                b $ :b controls
                c $ :c controls
                unit 6
                size 16
                left-p $ [] 110 60 50
                right-p $ [] 120 40 50
                y-p $ [] 110 50 50
                angle $ * &PI b
                q $ quaternion (cos angle) (sin angle) 0 0
                q' $ quaternion (cos angle)
                  negate $ sin angle
                  , 0 0
              quatrefoil.alias/create-element :group ({})
                join-children
                  []
                    point-light $ {} (:color 0xffff55) (:intensity 2) (:distance 200)
                      :position $ [] -10 20 0
                    comp-value
                      {} (:value a) (:position left-p) (:speed 0.6) (:color 0xccaaff) (:show-text? true)
                        :bound $ [] 0 20
                      fn (v d!)
                        hint-fn $ Fn Number
                          Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                          -> Unit
                        d! cursor $ assoc state :a v
                    comp-value
                      {} (:value b) (:position right-p) (:speed 0.001) (:color 0xccaaff) (:show-text? true) (:fract-length 4)
                        :bound $ [] 0 1
                      fn (v d!)
                        hint-fn $ Fn Number
                          Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                          -> Unit
                        d! cursor $ assoc state :b v
                    comp-value
                      {} (:value c) (:position y-p) (:speed 0.6) (:color 0xccaaff) (:show-text? true)
                        :bound $ [] 0 20
                      fn (v d!)
                        hint-fn $ Fn Number
                          Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                          -> Unit
                        d! cursor $ assoc state :c v
                    sphere $ {} (:radius 1)
                      :position $ [] 0 0 0
                      :rotation $ [] 0 0 0
                      :scale $ [] 1 1 1
                      :material material-object
                  ->
                    range $ + (floor a) (floor c)
                    map $ fn (level)
                      quatrefoil.alias/create-element :group ({})
                        join-children
                          -> (range size)
                            map $ fn (idx)
                              let
                                  x $ * unit idx
                                mesh-line $ {}
                                  :points $ ->
                                    range (negate size) 1
                                    map $ fn (j)
                                      let
                                          z $ * unit j
                                          a $ floor a
                                        q-position $ left-times (&min level a) (- level a) q q' $ quaternion 0 x 0 z
                                  :position $ [] 0 0 0
                                  :material $ assoc material-mesh-line :color $ hslx (* level 60) 50 60
                          ->
                            range (negate size) 1
                            map $ fn (idx)
                              let
                                  x $ * unit idx
                                mesh-line $ {}
                                  :points $ -> (range size)
                                    map $ fn (j)
                                      let
                                          z $ * unit j
                                          a $ floor a
                                        q-position $ left-times (&min level a) (- level a) q q' $ quaternion 0 z 0 x
                                  :position $ [] 0 0 0
                                  :scale $ [] 1 1 1
                                  :material $ assoc material-mesh-line :color $ hslx (* level 60) 50 60
          :examples $ []
          :schema $ quote $ Fn ControlBranch (-> quatrefoil.schema/Shape) (:features :js-ffi)
        'comp-tabs $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-tabs (selected-tab on-change)
            quatrefoil.alias/create-element :group
              {} $ :position $ [] 0 0 0
              -> ([] :grid :field :trail)
                map-indexed $ fn (idx tab)
                  group
                    {} $ :position $ [] -40 (* 10 idx) 0
                    box $ {} (:width 8) (:height 4) (:depth 0.4)
                      :position $ [] 0 0 0
                      :material $ {} (:kind :mesh-lambert)
                        :color $ if (= tab selected-tab) 0xaaaa33 0x555533
                        :opacity 1
                        :transparent true
                      :event $ {} $ :click
                        fn (e d!)
                          hint-fn $ Fn js-ffi.browser/MouseEventHost
                            Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                            -> Unit
                          on-change tab d!
                    text $ {}
                      :text $ str tab
                      :position $ [] -4 0 1
                      :material $ {} (:kind :mesh-lambert) (:color 0xffffaa) (:opacity 1) (:transparent true)
                      :size 1.4
                      :depth 0.1
          :examples $ []
          :schema $ quote $ Fn Tag
            Fn Tag
              Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
              -> Unit
            -> quatrefoil.schema/Shape
            :features :js-ffi
        'comp-trail-play $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-trail-play (states)
            let
                cursor $ :cursor states
                state $ :data states
                controls $ decode-map-as state app.comp.container/VectorControls
                a $ :a controls
                times $ floor $ :times controls
                q $ quaternion
                  .unwrap $ nth a 1
                  .unwrap $ nth a 0
                  , 0 0
              group ({})
                point-light $ {} (:color 0xffff55) (:intensity 2) (:distance 200)
                  :position $ [] -10 20 0
                group
                  {} $ :position $ [] 30 0 0
                  comp-value
                    {} (:speed 0.5) (:color 0xccaaff) (:show-text? true) (:label |times) (:fract-length 1)
                      :value $ :times controls
                      :position $ [] 40 10 0
                      :bound $ [] 0 100
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      d! cursor $ assoc state :times v
                  comp-value
                    {} (:speed 0.05) (:color 0xccaaff) (:show-text? true) (:label |x)
                      :value $
                        first a
                        , .unwrap
                      :position $ [] 20 10 0
                      :bound $ [] -20 20
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      d! cursor $ assoc state :a $ [] v
                        (last a) .unwrap
                  comp-value
                    {} (:speed 0.05) (:color 0xccaaff) (:show-text? true) (:label |w)
                      :value $
                        last a
                        , .unwrap
                      :position $ [] 28 10 0
                      :bound $ [] -20 20
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      d! cursor $ assoc state :a $ []
                          first a
                          , .unwrap
                        , v
                  comp-value
                    {} (:speed 0.02) (:color 0xccaaff) (:show-text? true) (:label |angle)
                      :value $ js/Math.atan2
                          nth a 1
                          , .unwrap
                        (nth a 0) .unwrap
                      :position $ [] 30 20 0
                      :bound $ [] -20 20
                    fn (v d!)
                      hint-fn $ Fn Number
                        Fn (List Tag) (Map Tag GridControlValue) (-> Unit)
                        -> Unit
                      let
                          length $ q-length q
                        d! cursor $ assoc state :a $ []
                          * length $ cos v
                          * length $ sin v
                sphere $ {} (:radius 1)
                  :position $ [] 0 0 0
                  :rotation $ [] 0 0 0
                  :scale $ [] 1 1 1
                  :material material-object
                quatrefoil.alias/create-element :group ({})
                  -> (make-cube-points 1 8)
                    map $ fn (p)
                      let
                          points $ ->
                            rotation-trail (:position p) q times
                            map q-position
                        mesh-line $ {} (:points points)
                          :position $ [] 5 -10 0
                          :material $ merge material-mesh-line $ {}
                            :color $ :color p
          :examples $ []
          :schema $ quote $ Fn ControlBranch (-> quatrefoil.schema/Shape) (:features :js-ffi)
        'empty-control-tree $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def empty-control-tree
            ControlTree :children ({}) :data None
          :examples $ []
          :schema $ quote ControlTree
        'join-children $ %{} 'CodeEntry (:doc "|保持左右顺序合并本示例的 Component/Shape 子节点，不接受任意非节点数据。")
          :code $ quote $ defn join-children (left right) (concat left right)
          :examples $ []
          :schema $ quote $ Fn (List SceneChild) (List SceneChild)
            -> $ List SceneChild
        'left-times $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn left-times (n m q q' v)
            if (<= n 0)
              if (<= m 0) v $ recur n (dec m) q q' $ &q* v q'
              recur (dec n) m q q' $ &q* q v
          :examples $ []
          :schema $ quote $ Fn Number Number quaternion.core/Quaternion quaternion.core/Quaternion quaternion.core/Quaternion (-> quaternion.core/Quaternion)
        'make-cube-plane $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-cube-plane (seed unit i)
            mapcat seed $ fn (j)
              hint-fn $ Fn Number $ -> (List CubePoint)
              make-cube-row seed unit i j
          :examples $ []
          :schema $ quote $ Fn (List Number) Number Number
            -> $ List CubePoint
        'make-cube-points $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-cube-points (size unit)
            let
                seed $ range-around size
              mapcat seed $ fn (i)
                hint-fn $ Fn Number $ -> (List CubePoint)
                make-cube-plane seed unit i
          :examples $ []
          :schema $ quote $ Fn Number Number
            -> $ List CubePoint
        'make-cube-row $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn make-cube-row (seed unit i j)
            map seed $ fn (k)
              CubePoint :position
                &q* (quaternion unit 0 0 0) (quaternion 0 i j k)
                , :color $ hslx
                  +
                    * (/ i 12) 360
                    , 180
                  +
                    * (/ j 12) 100
                    , 80
                  +
                    * (/ k 16) 100
                    , 70
          :examples $ []
          :schema $ quote $ Fn (List Number) Number Number Number
            -> $ List CubePoint
        'material-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def material-line
            {} (:kind :line-basic) (:color 0xaaaaff) (:opacity 0.9) (:transparent true)
          :examples $ []
          :schema $ quote $ Map Tag MaterialValue
        'material-mesh-line $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def material-mesh-line
            {} (:kind :mesh-line) (:color 0xaaaaff) (:opacity 0.8) (:depthTest true) (:lineWidth 0.01) (:transparent true)
          :examples $ []
          :schema $ quote $ Map Tag MaterialValue
        'material-object $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def material-object
            {} (:kind :mesh-lambert) (:color 0xafdff5) (:opacity 1) (:transparent false)
          :examples $ []
          :schema $ quote $ Map Tag MaterialValue
        'q-position $ %{} 'CodeEntry
          :doc "|Extract xyz as a Calcit List for Quatrefoil positions and mesh-line points; q-to-js produces a JavaScript xyzw array, which is not the renderer data contract."
          :code $ quote $ defn q-position (value)
            match value $
              :quaternion scalar x y z
              [] x y z
          :examples $ []
          :schema $ quote $ Fn quaternion.core/Quaternion
            -> $ Tuple Number Number Number
          :tests $ [] $ %{} 'TestEntry (:name |renderer-position-is-calcit-xyz-list)
            :code $ quote $ assert= ([] 1 2 3)
              q-position $ quaternion 0 1 2 3
        'range-around $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn range-around (n)
            range (negate n) (inc n)
          :examples $ []
          :schema $ quote $ Fn Number
            -> $ List Number
        'read-control-branch $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn read-control-branch (store branch defaults)
            let
                child $ .unwrap-or
                  get (:children store) branch
                  , empty-control-tree
              ControlBranch :cursor ([] branch) :data $ .unwrap-or (:data child) defaults
          :examples $ []
          :schema $ quote $ Fn ControlTree Tag (Map Tag GridControlValue) (-> ControlBranch)
        'rotate-times $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotate-times (start q times)
            if (<= times 0) start $ rotate-times (&q* start q) q $ dec times
          :examples $ []
          :schema $ quote $ Fn quaternion.core/Quaternion quaternion.core/Quaternion Number (-> quaternion.core/Quaternion)
        'rotation-trail $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotation-trail (start q times)
            rotation-trail-loop ([] start) start q times
          :examples $ []
          :schema $ quote $ Fn quaternion.core/Quaternion quaternion.core/Quaternion Number
            -> $ List quaternion.core/Quaternion
        'rotation-trail-loop $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn rotation-trail-loop (acc curr q times)
            if (<= times 0) acc $ let
                next $ &q* curr q
              rotation-trail-loop (conj acc next) next q $ dec times
          :examples $ []
          :schema $ quote $ Fn (List quaternion.core/Quaternion) quaternion.core/Quaternion quaternion.core/Quaternion Number
            -> $ List quaternion.core/Quaternion
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.comp.container
          :require
            quatrefoil.alias :refer $ group box sphere point-light ambient-light perspective-camera scene text spline mesh-line
            quatrefoil.core :refer $ defcomp hslx
            quatrefoil.comp.control :refer $ comp-value comp-value-2d
            quaternion.core :refer $ &q* q* q-length quaternion
    'app.config $ %{} 'FileEntry
      :defs $ {} $ 'dev?
        %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :examples $ []
          :schema $ quote Bool
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store app.comp.container/empty-control-tree
          :examples $ []
          :schema $ quote $ Ref app.comp.container/ControlTree
        'MobileDetectHost $ %{} 'CodeEntry (:doc |)
          :code $ quote $ deftrait MobileDetectHost
            .mobile? $ Fn app.main/MobileDetectHost $ -> (JsNullish String)
          :examples $ []
          :ffi $ {} (:backend :js) (:kind :external-object) (:target :browser)
            :names $ {} $ :mobile? |mobile
          :schema $ quote Trait
          :tags $ #{} :ffi :js-host
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op op-data)
            reset! *store $ cond
                list? op
                updater @*store
                  decode-map-as op $ List Tag
                  decode-map-as op-data $ Map Tag app.comp.container/GridControlValue
              (and (tag? op) (= op :states))
                let
                    args $ decode-map-as op-data $ Tuple (List Tag) (Map Tag app.comp.container/GridControlValue)
                  let[] (path state) args $ updater @*store path state
              true @*store
            , &unit
          :examples $ []
          :schema $ quote $ Fn Action Payload (-> Unit) (:generics Action Payload) (:features :js-ffi :state) (:open :decode)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            when dev? (calcit.js/load-console-formatter!) (println "|Run in dev mode")
            inject-tree-methods
            set-perspective-camera! $ {} (:fov 40) (:near 0.1) (:far 100)
              :position $ [] 0 0 8
              :aspect $ / (viewport-width) (viewport-height)
            let
                canvas-el $
                  query-selector |canvas
                  , .unwrap
              init-renderer! canvas-el $ {} $ :background 0x110022
            render-app!
            add-watch! *store :changes $ fn (store prev) (render-app!)
            calcit.js/set! js/window.onkeydown handle-key-event
            render-control!
            handle-control-events
            init-controls!
            println "|App started!"
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mobile? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn mobile? ()
            let
                detector $ js-cast (calcit.js/new mobile-detect js/window.navigator.userAgent) 'app.main/MobileDetectHost
              js-present? $ detector .mobile?
          :examples $ []
          :schema $ quote $ Fn (-> Bool) (:features :js-ffi)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if
              not $ js-nullish? build-errors
              hud! |error build-errors
              do (hud! |ok~ nil) (clear-cache!)
                when (mobile?) (clear-control-loop!) (handle-control-events)
                remove-watch! *store :changes
                add-watch! *store :changes $ fn (store prev) (render-app!)
                render-app!
                calcit.js/set! js/window.onkeydown handle-key-event
                println "|Code updated."
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! () (; println "|Render app:")
            render-canvas! (comp-container @*store) dispatch!
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            quatrefoil.core :refer $ render-canvas! *global-tree clear-cache! init-controls! init-renderer! handle-key-event handle-control-events
            quatrefoil.dsl.object3d-dom :refer $ set-perspective-camera!
            app.comp.container :refer $ comp-container
            |three :as THREE
            touch-control.core :refer $ render-control! start-control-loop! clear-control-loop!
            |mobile-detect :default mobile-detect
            |bottom-tip :default hud!
            |./calcit.build-errors :default build-errors
            app.config :refer $ dev?
            js-ffi.browser :refer $ viewport-width viewport-height query-selector
            app.updater :refer $ updater
            |@quatrefoil/utils :refer $ inject-tree-methods
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store path state)
            match (first path)
              (:none)
                assoc store :data $ Some state
              (:some key)
                let
                    children $ :children store
                    child $ .unwrap-or (get children key) app.comp.container/empty-control-tree
                  assoc store :children $ assoc children key $ updater child (rest path) state
          :examples $ []
          :schema $ quote $ Fn app.comp.container/ControlTree (List Tag) (Map Tag app.comp.container/GridControlValue) (-> app.comp.container/ControlTree)
          :tests $ [] $ %{} 'TestEntry (:name |preserves-root-and-nested-controls)
            :code $ quote $ let
                defaults $ {} $ :a 12
                root $ updater app.comp.container/empty-control-tree ([])
                  {} $ :tab :trail
                grid $ updater root ([] :grid-play)
                  {} $ :a 5
                final-tree $ updater grid ([] :grid-play :extra)
                  {} $ :a $ [] 2 3
                branch $ app.comp.container/read-control-branch final-tree :grid-play defaults
                extra $ .unwrap $ get
                  :children $ .unwrap $ get (:children final-tree) :grid-play
                  , :extra
              assert=
                Some $ {} $ :tab :trail
                :data final-tree
              assert= ([] :grid-play) (:cursor branch)
              assert=
                {} $ :a 5
                :data branch
              assert=
                Some $ {} $ :a ([] 2 3)
                :data extra
              assert= defaults $ :data $ app.comp.container/read-control-branch final-tree :field-play defaults
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
