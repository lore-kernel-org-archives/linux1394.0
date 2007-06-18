Message-ID: <59ad55d30706181104v1ce7cfcbg86aafb2fb64ab041@mail.gmail.com>
Date: Mon, 18 Jun 2007 14:04:36 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH v3] firewire: optimize gap count with 1394b leaf nodes
In-Reply-To: <tkrat.d9ab0e329f1ceb0a@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.fbf885acd0c22f81@s5r6.in-berlin.de>
	<20070611184822.GA25812@redhat.com>
	<466DAB7E.6030504@s5r6.in-berlin.de>
	<tkrat.d5a6632ddd0e44ee@s5r6.in-berlin.de>
	<59ad55d30706180918k4e2a04e4va8c6555938e5c742@mail.gmail.com>
	<tkrat.4005606b2fa823cd@s5r6.in-berlin.de>
	<tkrat.d9ab0e329f1ceb0a@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, linux1394-devel@lists.sourceforge.net

On 6/18/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> > Table-based gap count optimization cannot be used if 1394b repeater PHYs
> > are present.  But it does work with 1394b leaf nodes.
>
> BTW, here are results from a stupid hdparm -tT test.  Devices used:
> (A) 1394b PCIe card, (B) 1394b OXFW912 dual-disk stripeset, (C) 1394a
> StorageLynx 2.5" disk.
>
> (B) -- (A) -- (C) gives 47 MB/s for B and 21 MB/s for C, when only one
> of B or C is used at a time.  This configuration works with legacy
> arbitration and default gap count.

Are the 21MB/s here with or without your patch?  I'm guessing with,
and in that case, what's the throughput without?

> (B) -- (A) gives 70 MB/s.  It's BOSS arbitration of course.
>
> (A) -- (C) gives 26 MB/s.  It's legacy arbitration with gap count = 5.

Kristian



