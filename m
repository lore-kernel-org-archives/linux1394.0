From: "Kurt Konolige" <konolige@AI.SRI.COM>
Subject: Nodemgr writes to CSR registers
Message-ID: <002901c344b0$fca41350$2b416b82@ai.sri.com>
MIME-Version: 1.0
In-Reply-To: <20030707115546.1758fbba.georgn@somanetworks.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 10:53:10 2003
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Folks, in recent versions of the nodemgr.c code, there are broadcast (node
63) writes to CSR address 0xFFFFF0000234.  In my CSR docs, I can't find
anything about this register, other than that it is "reserved".  The code
seems to treat it as a place for putting the ISO broadcast channel number.
Are there more recent CSR docs for IEEE 1394?

Cheers --Kurt




