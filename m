Subject: RE: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGMEMJBIAB.mknecht@controlnet.com>
References: <NDBBLGIKBJENLAMOLFHGMEMJBIAB.mknecht@controlnet.com>
Message-Id: <1046318752.1894.73.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 20:19:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 19:21, Mark Knecht wrote:
> Also, what about uncompressed video?

Digital Camera uncompressed video does not use timestamps at all, but it
is not NTSC either. Digital Camera is super easy to work with. It
actually uses the iso header Sy field to indicate the start of a frame.






