From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Resolution used to capture from a DV Camcorder
Message-ID: <20030814141830.A23008@morpheus>
References: <3F3B3E21.1040709@fernuni-hagen.de>
Mime-Version: 1.0
In-Reply-To: <3F3B3E21.1040709@fernuni-hagen.de>; from Alexander.Block@fernuni-hagen.de on Thu, Aug 14, 2003 at 09:45:37AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 17 11:01:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Block <Alexander.Block@fernuni-hagen.de>
Cc: linux1394-devel@lists.sourceforge.net

* Alexander Block (Alexander.Block@fernuni-hagen.de) wrote:
> I am using a Sony MiniDV Camcorder (DCR-PC110E) connected to my
linux box via Firewire. I am already able to get a snapshot using
libraw1394. The received image is a 720x576x3. I am wondering if this
is the only resolution that could be used when connected to a 1394
device. Is it possible to use another (higher) resolution ?

DV (PAL) is by definition 576 lines of 720 samples. Standard DV
cameras can't go any higher. Some cameras might have a "still image"
interface for higher-res stills (libdc1394), but most don't.

Regards,
Dan




