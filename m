Message-Id: <200404030604.i3364032029784@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] enable cycle master
In-Reply-To: <20040402140051.GA32113@codepoet.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr  2 22:05:05 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: andersen@codepoet.org
Cc: linux1394-devel@lists.sourceforge.net

On  2 Apr, Erik Andersen wrote:
> I still get sbp2 login
> timeouts on that one card for cold pluged devices.

Does not surprise me. Like the subject says, the patch adds only
an obscure (though required by standard) feature for iso
operation. It does not interfere with asynch hilivel like sbp2.

(As I said before, it surprises me though that the present part
of this code region, the root selection/ root holdoff, disturbs
SBP-2 functionality.) Erik, maybe the PHY of the card in question
is buggy WRT operation as root node, e.g. arbitration granting
and so forth? When you run the bus with your own patch, may the
card be root, or is there *always* an external node being root?

If the latter is true, what happens when you select the card as
new root and reset the bus manually (using e.g. 1394commander)?
-- 
Stefan Richter
-=====-=-=-- -=-- ---==
http://arcgraph.de/sr/




