Subject: HM-DH30000U and linux firewire
From: Jeff Gustafson <ncjeffgus@zimage.com>
Message-Id: <1107917552.21171.45.camel@polly.zimage.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  8 18:53:50 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello all,
	I've been playing around with the dev version of libiec61883.  It looks
like there are tools to finally send my mpeg-ts files to the JVC HM-
DH30000U DVHS deck.  I can't seem to get it to work though.  Here is
what plugreport shows:

./plugreport
Host Adapter 0
==============

Node 0 GUID 0x000d6100002c344a
------------------------------
libiec61883 error: error reading oMPR
libiec61883 error: error reading iMPR

Node 1 GUID 0x00808801011002b1
------------------------------
oMPR n_plugs=1, data_rate=1, bcast_channel=63
oPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
        channel=63, data_rate=1, overhead_id=15, payload=146
iMPR n_plugs=2, data_rate=1
iPCR[0] online=0, bcast_connection=0, n_p2p_connections=0
        channel=63
iPCR[1] online=1, bcast_connection=0, n_p2p_connections=0
        channel=63

	For sending the file I'm using the command: 

		cat filename | ./test-mpeg2 -t 1 -p 0

	Is there anything special I need to twiddle with for the deck to start
taking in the MPEG streams?  
	I'm borrowing this deck so I don't have any tapes with pre-recorded
stuff on them to know if I can receive anything yet.
	Am I jumping in too early the dev versions of this stuff or should this
work?

				...Jeff




