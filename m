From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: (no subject)
Message-ID: <20030730182718.B24784@morpheus>
References: <5586DDC4D6DEF04CA34515FCDA8B718CCD14@ntexchange.fillfactory.com>
Mime-Version: 1.0
In-Reply-To: <5586DDC4D6DEF04CA34515FCDA8B718CCD14@ntexchange.fillfactory.com>; from Pieter.Willems@FillFactory.com on Wed, Jul 30, 2003 at 09:04:39AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 30 15:29:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Willems <Pieter.Willems@FillFactory.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

* Pieter Willems (Pieter.Willems@FillFactory.com) wrote:
> (the camera first puts them in its memory) from the memory to an other 
> pc (on wich for example windows is running. For this I would like to 
> use the sbp2 protocol (so the pc will actually ask for the images). I 
> am a compleet newbie on sbp2 on ieee1394 so could you please help me 
> with some sample programs/code.

It may be easier to use isochronous or asynchronous transmission
rather than sbp2... I know a lot about isochronous 1394, so I could
help you with that option. (Windows offers an isochronous reception
API, right?)

Regards,
Dan



