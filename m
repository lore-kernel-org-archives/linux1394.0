Date: Wed, 10 Dec 2008 23:37:52 +0100
Subject: Iterating the FFADO iso handlers on Juju
Message-ID: <20081210223752.GU2348@ltw.loris.tv>
MIME-Version: 1.0
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Hi!

I guess I've tracked down the last remaining issue we had on the "Why
doesn't FFADO work on Juju?" list: the iso handlers were not iterated.

Iterating the handlers from FFADO's point of view means monitoring the
FD for POLLIN and then call iterate:

        if(m_poll_fds_shadow[i].revents & (POLLIN)) {
            m_IsoHandler_map_shadow[i]->iterate(ctr_at_poll_return);

It turned out that these events were always zero (0), indicating they're
monitoring the wrong fd.

The m_poll_fds_shadow array is initialized as

   m_poll_fds_shadow[cnt].fd = h->getFileDescriptor();

with

   int getFileDescriptor() { return raw1394_get_fd(m_handle);};


The following patch to libraw1394 makes the message go away, though I
don't know if it's really the way to go (read: Does it break other apps?
Was it right in the first place?)

diff --git a/src/fw.c b/src/fw.c
index 03e34a7..b7f5232 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -520,7 +520,7 @@ int fw_busreset_notify (fw_handle_t handle, int off_on_switch)
 
 int fw_get_fd(fw_handle_t handle)
 {
-	return handle->epoll_fd;
+	return handle->iso.fd;
 }
 
 nodeid_t fw_get_local_id(fw_handle_t handle)


Pieter: I now get tons of

08953618222: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
 discrepancy
08953618237: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4810, 68100
00, 89900D1, 8AEBA6F, 693A0D1, 3, 4, 3, 105824465
08953618255: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8086 
08953618273: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
 discrepancy
08953618287: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4811, 68110
00, 89910D1, 8AEC33C, 693A0D1, 3, 4, 3, 105827537
08953618304: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8087 
08953618326: Warning (IsoHandler.cpp)[ 451] putPacket: reconstructed CTR counter
 discrepancy
08953618340: Warning (IsoHandler.cpp)[ 453] putPacket:  ingredients: 4812, 68120
00, 89920D1, 8AEC83A, 693A0D1, 3, 4, 3, 105830609
08953618358: Warning (IsoHandler.cpp)[ 454] putPacket:  diffcy = 8088 


Could that be due to the low split timeout or is it more likely
indicating erroneous data in the callback?


Adr"will we see ISO streaming until xmas? ;)"ian

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver



