package
{
	import flash.display.MovieClip;
	import flash.utils.ByteArray;
	import flash.display.Shape;

	import feathers.controls.Application;
	import feathers.controls.Button;
	import feathers.style.IDarkModeTheme;
	import feathers.style.Theme;

	import format.SVG;

	public class SVGTest extends Application
	{
		[Embed(source="kenney_warning.svg", mimeType="application/octet-stream")]
		private static const exampleSVG:Class;

		[SWF(frameRate="60")]
		public function SVGTest()
		{
			// Init haxe for the SWCs
			haxe.initSwc(this as MovieClip);

			// Init feathers theme
			var theme:IDarkModeTheme = Theme.get_fallbackTheme() as IDarkModeTheme;
			theme.set_darkMode(true);
			
			super();			

			// Load SVG
			var svg:ByteArray = new exampleSVG() as ByteArray;
			const svgData:String = svg.readUTFBytes(svg.length);

			// Render SVG
			var svgDO:Shape = new Shape();
			var svgRenderer:SVG = new SVG(svgData);
			svgRenderer.render(svgDO.graphics);

			// Make Example button with SVG
			var button:Button = new Button();
			button.icon = svgDO;
			button.x = 150;
			button.y = 100;
			button.scaleX = button.scaleY = 4;
			addChild(button);
		}
	}
}
