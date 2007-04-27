Message-ID: <59ad55d30704270621wccdd082x4964df16d6746ee3@mail.gmail.com>
Date: Fri, 27 Apr 2007 09:21:18 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH -mm] FW: don't use extern on public symbols
In-Reply-To: <463138BB.4010100@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20070425224316.b22ed0cd.randy.dunlap@oracle.com>
	<463138BB.4010100@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Randy Dunlap <randy.dunlap@oracle.com>, akpm <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

On 4/26/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Randy Dunlap wrote:
> > Make firewire entry points not 'extern':
>
> Committed to linux1394-2.6.git. Thanks,

Thanks, Stefan.  The extern keywords there was a leftover from when
these functions were extern inline in the fw-device.h header file.

Kristian



