Subject: Re: 1394 Driver Questions
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021019154451.A32366@morpheus>
References: <1035048862.3db1979ee70cc@imap.ru.ac.za> 
	<20021019154451.A32366@morpheus>
Message-Id: <1035058821.2459.302.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 19 13:27:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: g98t4414@campus.ru.ac.za, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Sat, 2002-10-19 at 15:44, Dan Maas wrote:
> * g98t4414@campus.ru.ac.za (g98t4414@campus.ru.ac.za) wrote:
> > Why allocate a block of 15 minor numbers to each driver ? I was
> > under the immpression that one minor number per driver was enough ?
> 
> dv1394 makes use of all 16 minors. (each minor specifies NTSC or PAL,
> record or playback, on card 1-4). I believe video1394 does also.

video1394 uses consecutive minors to address a card/host adapter/port
(call it what you will). 






