Message-ID: <405DE3ED.6060709@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: libraw1394 misc fixes
Content-Type: multipart/mixed;
 boundary="------------020408070602070706050703"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 21 10:51:07 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.
--------------020408070602070706050703
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

As a followup to the discussion about libraw1394 autoconf macros (and 
with the hidden agenda of getting a release out that we can use for 
libiec61883 ;-) ), I've been fixing bits and pieces in libraw1394:

	- add ieee1394-ioctl.h to libraw1394_la_SOURCES
	- make doc missed a closing tag
	- m4 macros need stricter quoting
	- Add a ChangeLog stub and use a 'svn log' dist-hook

With these changes make dist works again and you can build an rpm from 
the tar.gz file.  So far it's pretty trivial, but this last bit requires 
concensus:

	- bump libraw1394 version to 1.1.0

Which means the next svn tag should be tags/1.1.0 and the tar ball 
should be libraw1394-1.1.0.tar.gz (e.g. just make dist).  So far I've 
only labelled it 1.1.0pre, because IIRC, Dan Dennedy has some pending 
changes to the raw-iso interface re sync bits?

	http://article.gmane.org/gmane.linux.kernel.firewire.devel/3499

Comments?
Kristian

--------------020408070602070706050703
Content-Type: text/x-diff; name="libraw1394-misc-fixes.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="libraw1394-misc-fixes.diff"

Index: libraw1394.m4
===================================================================
--- libraw1394.m4	(revision 139)
+++ libraw1394.m4	(working copy)
@@ -3,7 +3,7 @@
 dnl This just unconditionally sets the options.  It should offer an option for
 dnl explicitly giving the path to libraw1394 on the configure command line.
 dnl
-AC_DEFUN(AC_LIB_RAW1394_FLAGS, [
+AC_DEFUN([AC_LIB_RAW1394_FLAGS], [
 LIBRAW1394_CPPFLAGS=""
 LIBRAW1394_CFLAGS=""
 LIBRAW1394_LIBS="-lraw1394"
@@ -16,7 +16,7 @@
 dnl
 dnl AC_LIB_RAW1394_HEADERS([ACTION_IF_FOUND[,ACTION_IF_NOT_FOUND]])
 dnl
-AC_DEFUN(AC_LIB_RAW1394_HEADERS, [
+AC_DEFUN([AC_LIB_RAW1394_HEADERS], [
 AC_REQUIRE([AC_LIB_RAW1394_FLAGS])
 
 ac_libraw1394_save_cppflags=$CPPFLAGS
@@ -38,7 +38,7 @@
 dnl
 dnl AC_LIB_RAW1394_LIBVERSION(MINIMUMVERSION[,ACTION_IF_FOUND[,ACTION_IF_NOT_FOUND]])
 dnl
-AC_DEFUN(AC_LIB_RAW1394_LIBVERSION, [
+AC_DEFUN([AC_LIB_RAW1394_LIBVERSION], [
 AC_REQUIRE([AC_PROG_CC])
 AC_REQUIRE([AC_LIB_RAW1394_FLAGS])
 
@@ -72,7 +72,7 @@
 dnl
 dnl AC_LIB_RAW1394_RUNTEST(MINIMUMVERSION[,ACTION_IF_FOUND
 dnl                        [,ACTION_IF_NOT_FOUND[,ACTION_IF_CROSS_COMPILING]]])
-AC_DEFUN(AC_LIB_RAW1394_RUNTEST, [
+AC_DEFUN([AC_LIB_RAW1394_RUNTEST], [
 ac_libraw1394_save_cppflags=$CPPFLAGS
 ac_libraw1394_save_cflags=$CFLAGS
 ac_libraw1394_save_libs=$LIBS
@@ -135,7 +135,7 @@
 dnl Versions before 0.9 can't be checked, so this will always fail if the
 dnl installed libraw1394 is older than 0.9 as if the library weren't found.
 dnl
-AC_DEFUN(AC_LIB_RAW1394, [
+AC_DEFUN([AC_LIB_RAW1394], [
 
 AC_LIB_RAW1394_FLAGS
 AC_LIB_RAW1394_HEADERS(ac_libraw1394_found=yes, ac_libraw1394_found=no)
Index: debian/Makefile.am
===================================================================
--- debian/Makefile.am	(revision 139)
+++ debian/Makefile.am	(working copy)
@@ -6,5 +6,4 @@
 	changelog				\
 	copyright				\
 	libraw1394.postinst.in			\
-	libraw1394-potato.postinst.in		\
 	libraw1394-dev.docs
Index: src/Makefile.am
===================================================================
--- src/Makefile.am	(revision 139)
+++ src/Makefile.am	(working copy)
@@ -15,7 +15,8 @@
 	arm.c             \
 	version.c         \
 	kernel-raw1394.h  \
-	raw1394_private.h
+	raw1394_private.h \
+	ieee1394-ioctl.h
 
 # headers to be installed
 pkginclude_HEADERS = raw1394.h csr.h ieee1394.h
Index: ChangeLog
===================================================================
--- ChangeLog	(revision 0)
+++ ChangeLog	(revision 0)
@@ -0,0 +1,16 @@
+								-*- text -*-
+	
+This project does not use a ChangeLog file.
+
+The source code of this project is managed by the Subversion revision
+control system (http://subversion.tigris.org), a very nice replacement
+for the venerable CVS.  One of the many nice features of Subversion is
+the 'log' command, which will give you the equivalent of a GNU style
+ChangeLog file.
+
+To view the Subversion log for this project you must have a Subversion
+client installed.  Type on the command line
+
+	$ svn://svn.linux1394.org/libraw1394/trunk
+
+to view the log.
Index: libraw1394.spec.in
===================================================================
--- libraw1394.spec.in	(revision 0)
+++ libraw1394.spec.in	(revision 0)
@@ -0,0 +1,80 @@
+%define prefix /usr
+
+Name: @PACKAGE@
+Version: @VERSION@
+Release: 1
+Copyright: LGPL
+Group: Libraries
+Source: http://linux1394.org/@PACKAGE@/@PACKAGE@-@VERSION@.tar.gz
+URL: http://linux1394.org
+BuildRoot: /var/tmp/@PACKAGE@-@VERSION@-root
+Summary: Streaming library for IEEE1394
+BuildRequires: openjade
+
+%changelog
+
+%description 
+
+The Linux kernel's IEEE 1394 subsystem provides access to the raw 1394
+bus through the raw1394 module.  This includes the standard 1394
+transactions (read, write, lock) on the active side, isochronous
+stream receiving and sending and dumps of data written to the
+FCP_COMMAND and FCP_RESPONSE registers.  raw1394 uses a character
+device to communicate to user programs using a special protocol.
+
+libraw1394 was created with the intent to hide that protocol from
+applications so that
+
+- the protocol has to be implemented correctly only once.
+
+- all work can be done using easy to understand functions instead of
+  handling a complicated command structure.
+
+- only libraw1394 has to be changed when raw1394's interface changes.
+
+%package devel
+Summary:  Development libs for libraw1394
+Group:    Development/Libraries
+Requires: %{name} = %{version}
+
+
+%description devel
+Development libraries needed to build applications against libraw1394
+
+%changelog
+
+%prep
+%setup
+
+%build
+CFLAGS="$RPM_OPT_FLAGS" ./configure --prefix=%{prefix}
+make
+
+%install
+rm -rf $RPM_BUILD_ROOT
+
+make prefix=$RPM_BUILD_ROOT%{prefix} install
+
+%clean
+rm -rf $RPM_BUILD_ROOT
+
+%post -p /sbin/ldconfig
+
+%postun -p /sbin/ldconfig
+
+%files
+%defattr(-, root, root)
+
+%doc AUTHORS COPYING.LIB NEWS README
+%{prefix}/lib/libraw1394.so.*
+
+%files devel
+%defattr(-, root, root)
+
+%{prefix}/bin/*
+%{prefix}/lib/*.so
+%{prefix}/lib/*a
+%{prefix}/include/*
+%{prefix}/man/*
+%{prefix}/lib/pkgconfig/libraw1394.pc
+%{prefix}/share/aclocal/libraw1394.m4
Index: configure.ac
===================================================================
--- configure.ac	(revision 139)
+++ configure.ac	(working copy)
@@ -1,7 +1,7 @@
 # process this file with autoconf to get a configure script
 
 AC_INIT(Makefile.am)
-AM_INIT_AUTOMAKE(libraw1394, 1.0.0)
+AM_INIT_AUTOMAKE(libraw1394, 1.1.0pre)
 AM_CONFIG_HEADER(config.h)
 
 AC_PROG_CC
@@ -26,6 +26,7 @@
 AC_OUTPUT([
 Makefile
 libraw1394.pc
+libraw1394.spec
 src/Makefile
 tools/Makefile
 doc/Makefile
Index: doc/libraw1394.sgml
===================================================================
--- doc/libraw1394.sgml	(revision 139)
+++ doc/libraw1394.sgml	(working copy)
@@ -319,6 +319,7 @@
 	be different nodes, so automatic behaviour would be very undesirable in
 	these cases.
       </para>
+    </sect1>
 
   </chapter>
 
Index: Makefile.am
===================================================================
--- Makefile.am	(revision 139)
+++ Makefile.am	(working copy)
@@ -8,8 +8,11 @@
 pkgconfigdir = @libdir@/pkgconfig
 pkgconfig_DATA = libraw1394.pc
 
-EXTRA_DIST = libraw1394.m4 libraw1394.pc
+EXTRA_DIST = libraw1394.m4 libraw1394.pc libraw1394.spec
 
+dist-hook:
+	svn log >$(distdir)/ChangeLog
+
 doc: psdoc pdfdoc htmldoc
 
 psdoc:

--------------020408070602070706050703--



