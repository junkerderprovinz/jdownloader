import java.awt.AWTEvent;
import java.awt.event.ContainerEvent;
import java.awt.event.HierarchyEvent;
import java.lang.reflect.Method;
import javax.swing.CellRendererPane;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JTable;

/** Events from a table's renderer pane must not start a highlighter pass, real tree changes must. */
public final class HighlighterPassEventsTest {
    private HighlighterPassEventsTest() {}

    private static Method marksChange;
    private static int failures;

    private static void expect(String name, AWTEvent e, boolean want) throws Exception {
        boolean got = (Boolean) marksChange.invoke(null, e);
        if (got == want) {
            System.out.println("OK: " + name);
        } else {
            System.err.println("FAIL: " + name + " (want " + want + ", got " + got + ")");
            failures++;
        }
    }

    public static void main(String[] args) throws Exception {
        marksChange = Class.forName("io.github.junkerderprovinz.HighlighterPass")
                .getDeclaredMethod("marksChange", AWTEvent.class);
        marksChange.setAccessible(true);

        CellRendererPane pane = new CellRendererPane();
        JPanel renderer = new JPanel();
        JLabel cell = new JLabel();
        renderer.add(cell);
        pane.add(renderer);
        expect("renderer added to a renderer pane is ignored",
                new ContainerEvent(pane, ContainerEvent.COMPONENT_ADDED, renderer), false);
        expect("hierarchy change inside a renderer pane is ignored",
                new HierarchyEvent(cell, HierarchyEvent.HIERARCHY_CHANGED, renderer, pane, HierarchyEvent.PARENT_CHANGED), false);

        JPanel detached = new JPanel();
        JLabel detachedCell = new JLabel();
        detached.add(detachedCell);
        expect("renderer taken out of a renderer pane is ignored",
                new HierarchyEvent(detachedCell, HierarchyEvent.HIERARCHY_CHANGED, detached, pane, HierarchyEvent.PARENT_CHANGED), false);

        JPanel view = new JPanel();
        JTable table = new JTable();
        expect("table added to a view marks a change",
                new ContainerEvent(view, ContainerEvent.COMPONENT_ADDED, table), true);
        expect("hierarchy change of a view marks a change",
                new HierarchyEvent(table, HierarchyEvent.HIERARCHY_CHANGED, table, view, HierarchyEvent.PARENT_CHANGED), true);

        if (failures != 0) {
            System.err.println(failures + " failure(s)");
            System.exit(1);
        }
        System.out.println("HighlighterPassEventsTest: all passed");
    }
}
