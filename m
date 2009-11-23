Date: Mon, 23 Nov 2009 01:19:36 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH firewire libraw1394 ffado] make ffado work with the new
	firewire stack
In-Reply-To: <20091119200002.GA15244@redhat.com>
Message-ID: <tkrat.a35e0ba1ab62b090@s5r6.in-berlin.de>
References: <20091119200002.GA15244@redhat.com>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On 19 Nov, Jay Fenlason wrote:
> Here is the final set of patches I used to get ffado to work with the
> new firewire stack.  With these patches, I was able to start ardour
> and record from and playback to my PreSonus Inspire1394 from a
> (mostly) Fedora 12 system.

Alas I was less successful.  I did the following:

  0. Did a quick test of a Terratec Phase X24FW on an OS X PC (playback
     test, and watching the level meter in the sound input prefs)
     to check whether the hardware is OK.

  1. Built ffado from svn (rev 1726 at the moment), built jack.

  2. Tested the Phase X24W with jack and ffado over raw1394 (playback)
     which more or less works (jack dies in very regular intervals of
     about 14...15 minutes usually; xruns are never reported, only a final
     "firewire ERR: wait status < 0! (= -1)", "DRIVER NT: could not run
     driver cycle".  This is no realtime system here though.)
     The Phase X24W is listed as a supported device at ffado.org.
     I am doing most tests on a TI TSB82AA2 card at the moment.

  3. Separated your kernel changes, committed them thus:
     http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=shortlog;h=refs/heads/fixes
     and combined with the other pending stuff:
     http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=shortlog;h=refs/heads/for-next
     Precisely, I'm running 2.6.32-rc7 plus a quilt series:
     http://user.in-berlin.de/~s5r6/linux1394/updates/2.6.32-rc7/

  4. Separated your libraw1394 changes, committed them thus:
     http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=shortlog;h=refs/heads/testing

     Jay, please check if I messed something up in these broken-up
     patches, and whether the changelogs are OK.

  5. Refreshed your ffado change because of a whitespace clash. Result
     inlined below.

  6. Rebuilt and reinstalled drivers, libraw1394, libffado, jack.

When I start jackd, it reports xruns at a frequency of an order of
magnitude of one per second.  Playback is therefore very choppy.  Soon,
jackd dies.  IOW sound gets through but it is unusable.

(Well, ffado is effectively unusable on the old drivers too due to the
15 minutes lifetime limitation, but still a lot better there than on
juju.)

Any idea what could have gone wrong?

Here is the refreshed ffado patch:
---
 libffado/src/libieee1394/IsoHandler.cpp        |   31 +----------------
 libffado/src/libieee1394/IsoHandler.h          |   16 ---------
 libffado/src/libieee1394/IsoHandlerManager.cpp |    3 --
 3 files changed, 2 insertions(+), 48 deletions(-)

Index: trunk/libffado/src/libieee1394/IsoHandlerManager.cpp
===================================================================
--- trunk.orig/libffado/src/libieee1394/IsoHandlerManager.cpp
+++ trunk/libffado/src/libieee1394/IsoHandlerManager.cpp
@@ -255,9 +255,6 @@ IsoTask::Execute()
             if (h->canIterateClient()) {
                 events = POLLIN | POLLPRI;
                 no_one_to_poll = false;
-                // if we are going to poll() it, let's ensure
-                // it can run until someone wants it to exit
-                h->allowIterateLoop();
             }
             m_poll_fds_shadow[i].events = events;
         }
Index: trunk/libffado/src/libieee1394/IsoHandler.cpp
===================================================================
--- trunk.orig/libffado/src/libieee1394/IsoHandler.cpp
+++ trunk/libffado/src/libieee1394/IsoHandler.cpp
@@ -84,7 +84,6 @@ IsoHandler::IsoHandler(IsoHandlerManager
    , m_Client( 0 )
    , m_speed( RAW1394_ISO_SPEED_400 )
    , m_prebuffers( 0 )
-   , m_dont_exit_iterate_loop( true )
    , m_State( eHS_Stopped )
    , m_NextState( eHS_Stopped )
    , m_switch_on_cycle(0)
@@ -420,22 +419,8 @@ enum raw1394_iso_disposition IsoHandler:
     #endif
 
     // iterate the client if required
-    if(m_Client) {
-        enum raw1394_iso_disposition retval = m_Client->putPacket(data, length, channel, tag, sy, pkt_ctr, dropped_cycles);
-        if (retval == RAW1394_ISO_OK) {
-            if (m_dont_exit_iterate_loop) {
-                return RAW1394_ISO_OK;
-            } else {
-                m_dont_exit_iterate_loop = true;
-                debugOutput(DEBUG_LEVEL_VERBOSE,
-                                "(%p) loop exit requested\n",
-                                this);
-                return RAW1394_ISO_DEFER;
-            }
-        } else {
-            return retval;
-        }
-    }
+    if(m_Client)
+        return m_Client->putPacket(data, length, channel, tag, sy, pkt_ctr, dropped_cycles);
 
     return RAW1394_ISO_OK;
 }
@@ -566,19 +551,7 @@ IsoHandler::getPacket(unsigned char *dat
                          this, getTypeString(), *length, m_max_packet_size);
         }
         #endif
-        if (retval == RAW1394_ISO_OK) {
-            if (m_dont_exit_iterate_loop) {
-                return RAW1394_ISO_OK;
-            } else {
-                m_dont_exit_iterate_loop = true;
-                debugOutput(DEBUG_LEVEL_VERBOSE,
-                                "(%p) loop exit requested\n",
-                                this);
-                return RAW1394_ISO_DEFER;
-            }
-        } else {
             return retval;
-        }
     }
 
     *tag = 0;
Index: trunk/libffado/src/libieee1394/IsoHandler.h
===================================================================
--- trunk.orig/libffado/src/libieee1394/IsoHandler.h
+++ trunk/libffado/src/libieee1394/IsoHandler.h
@@ -142,21 +142,6 @@ public:
 
     bool canIterateClient(); // FIXME: implement with functor
 
-    /**
-     * @brief request that the handler exits the packet processing loop ASAP
-     *
-     * The raw1394 lib doesn't provide a means to stop the packet iteration loop
-     * except when the iterate callback returns a DEFER value. Calling this function
-     * will make the callback return DEFER ASAP.
-     */
-    void requestIterateLoopExit() {m_dont_exit_iterate_loop = false;};
-    /**
-     * @brief allow the handler to stay in the packet processing loop
-     *
-     * This resets the state set by requestIterateLoopExit()
-     */
-    void allowIterateLoop() {m_dont_exit_iterate_loop = true;};
-
 
     /**
      * @brief get last cycle number seen by handler
@@ -202,7 +187,6 @@ private:
 
     enum raw1394_iso_speed m_speed;
     unsigned int m_prebuffers;
-    bool m_dont_exit_iterate_loop;
 
     // the state machine
     enum EHandlerStates {

-- 
Stefan Richter
-=====-==--= =-== =-===
http://arcgraph.de/sr/




