From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: libraw1394 compatibility with ieee1394 brach linux-2.4
Message-ID: <20021230172607.A20295@morpheus>
References: <20021230175511.45855.qmail@web13707.mail.yahoo.com>
Mime-Version: 1.0
In-Reply-To: <20021230175511.45855.qmail@web13707.mail.yahoo.com>; from mekkes2020@yahoo.com on Mon, Dec 30, 2002 at 09:55:11AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 30 14:27:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Greg Mekkes <mekkes2020@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

* Greg Mekkes (mekkes2020@yahoo.com) wrote:
> Is libraw1394 trunk compatible with ieee1394 branch linux-2.4?
> Or do I have to use a libraw1394 dated prior to the ieee1394
> trunk becoming 2.5 only, which I believe is libraw1394-97?

The "core" features of libraw1394 should be compatible; however there
may be problems with recent additions like address range mapping and
the new isochronous API. As long as you aren't using these features,
then the latest libraw should work fine...

Although we have officially dropped 2.4 support in the ieee1394 trunk,
I still routinely use it with kernel 2.4. (some minor compilation
fixes may be necessary)

Regards,
Dan



