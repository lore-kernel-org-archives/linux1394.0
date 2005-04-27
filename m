Subject: Possible bug signed vs. unsigned
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
Message-Id: <1114653512.7111.216.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 27 19:00:36 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi !

ieee1394_core.h contains these definitions in struct hpsb_packet:

        /* These are core internal. */
        signed char tlabel;
        char ack_code;
        char tcode;

Should ack_code and tcode be either explicitely signed or explicitely
unsigned ? I've seen a patch by paulus making ack_code explicitely
signed a while ago, but it seem to have never made it in.

(FYI: On some archs, like ppc, char is unsigned by default)

Ben.




