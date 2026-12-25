/*
 * Copyright 2025 elementary, Inc. (https://elementary.io)
 * SPDX-License-Identifier: GPL-3.0-or-later
 */

/**
 * A simple test case class. To use it inherit from it and add test methods
 * in the constructor using {@link add_test}. Override {@link set_up} and {@link tear_down}
 * to provide per-test-method setup and teardown. Then add its suite to the root suite in `main()`
 * (with GLib.Test fixtures, as gala's tests do).
 */
public abstract class Vr.Tests.TestCase : Object {
    public delegate void TestMethod ();

    private GLib.TestSuite suite;

    construct {
        suite = new GLib.TestSuite (get_type ().name ());
    }

    /* The suite, to be added to the program's root suite once */
    public GLib.TestSuite take_suite () {
        return (owned) suite;
    }

    protected void add_test (string name, TestMethod test) {
        var test_case = new GLib.TestCase (
            name,
            set_up,
            (TestFixtureFunc) test,
            tear_down
        );

        suite.add ((owned) test_case);
    }

    public virtual void set_up () {
    }

    public virtual void tear_down () {
    }
}
