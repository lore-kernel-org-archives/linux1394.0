From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: 1394 Driver Questions
Message-ID: <20021019154451.A32366@morpheus>
References: <1035048862.3db1979ee70cc@imap.ru.ac.za>
Mime-Version: 1.0
In-Reply-To: <1035048862.3db1979ee70cc@imap.ru.ac.za>; from g98t4414@campus.ru.ac.za on Sat, Oct 19, 2002 at 07:34:22PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 12:46:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: g98t4414@campus.ru.ac.za
Cc: linux1394-devel@lists.sourceforge.net

* g98t4414@campus.ru.ac.za (g98t4414@campus.ru.ac.za) wrote:
> Why allocate a block of 15 minor numbers to each driver ? I was
> under the immpression that one minor number per driver was enough ?

dv1394 makes use of all 16 minors. (each minor specifies NTSC or PAL,
record or playback, on card 1-4). I believe video1394 does also.

raw1394 is fairly unique in that it multiplexes all of your 1394 cards
on one minor device.

Regards,
Dan



