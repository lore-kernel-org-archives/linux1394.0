Date: Mon, 18 Jun 2012 02:33:39 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 4/4 libraw1394] Increase libtool version to 2.1.0
Message-ID: <20120618023339.3a232386@stein>
In-Reply-To: <20120618022713.78d98e88@stein>
References: <20120618022713.78d98e88@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Jonathan Woithe <jwoithe@just42.net>

due to the API additions since 2.0.9:
    raw1394_add_config_rom_descriptor()
    raw1394_remove_config_rom_descriptor()
    raw1394_read_cycle_timer_and_clock()

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 configure.ac |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/configure.ac b/configure.ac
index 88e4908..8da190a 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1,6 +1,6 @@
 # process this file with autoconf to get a configure script
 
-AC_INIT(libraw1394, 2.0.9)
+AC_INIT(libraw1394, 2.1.0)
 AC_CONFIG_SRCDIR(src/raw1394.h)
 AM_CONFIG_HEADER(config.h)
 
@@ -16,9 +16,9 @@ AC_C_CONST
 AC_C_BIGENDIAN
 
 # set the libtool so version numbers
-lt_major=11
-lt_revision=1
-lt_age=0
+lt_major=12
+lt_revision=0
+lt_age=1
 
 AC_SUBST(lt_major)
 AC_SUBST(lt_revision)
-- 
1.7.10.2



-- 
Stefan Richter
-=====-===-- -==- =--=-
http://arcgraph.de/sr/



