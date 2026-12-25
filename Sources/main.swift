let model = Model()
MenuApp(symbol: "camera", onOpen: model.open, onClose: model.close, panel: Panel(model: model)).run()
