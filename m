Message-ID: <27dd34e60901150057i24b9fb71p595c73865d4c3c62@mail.gmail.com>
Date: Thu, 15 Jan 2009 00:57:07 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: firewire-cdev: ioctls needed for libraw1394's
	raw1394_channel_modify and raw1394_bandwidth_modify?
In-Reply-To: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.077384cf6b8148ce@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, Jan 1, 2009 at 5:13 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> input plug register on the local node?  AFAICT neither dvgrab nor kino
> use raw1394_channel_modify and raw1394_bandwidth_modify, not even
> through libiec61883.)

dvgrab indirectly uses channel_modify when you use its -guid option to
establish a point-to-point connection.

-- 
+-DRD-+



