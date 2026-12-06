extension String: SVG_Render.View {
    public var body: some SVG_Render.View {
        SVG_Render.Text(self)
    }
}
