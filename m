From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso update & documentation
Message-ID: <20021028203249.A22284@morpheus>
References: <20021028202015.A22233@morpheus> <006601c27ee9$68a24560$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <006601c27ee9$68a24560$2b416b82@ai.sri.com>; from konolige@AI.SRI.COM on Mon, Oct 28, 2002 at 05:20:46PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 17:34:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: Dan Dennedy <dan@dennedy.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

* Kurt Konolige (konolige@AI.SRI.COM) wrote:
> I get the Dans confused...

So do I...

> Dan M, you might take a look at video1394 to see how it handles
> setting up the chaining DMA program to fill a buffer-per-frame using
> the sync bit.  ...  the app can require 50% more CPU time than a
> buffer-per-frame scheme.

Understood, and noted.

This is definitely going to require a separate API =). Now I
understand why the OHCI architecture needs to be so flexible...

Anyway, please sit tight. Let me get IEC 61883 streaming stuff working
right, then I'll take a look at the specific needs of buffer-per-frame
mode.

Regards,
Dan



