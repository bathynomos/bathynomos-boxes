import BathynomOS.Design
import BathynomOS.Boxes

// An icon that BathynomOS.Design does not have.
PathShape {
    required property string name

    path: BoxIcons.path(name)
    drawingSize: Icons.viewBoxSize
}
