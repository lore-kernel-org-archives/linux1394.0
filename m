From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: AW: Problems with new rawISO - API.
Message-ID: <20021129163605.A16158@morpheus>
References: <1038339896.19637.363.camel@kino.dennedy.org> <JLEJKDDDJJPLMPDKAIMOKEAICBAA.kuebler@ira.uka.de>
Mime-Version: 1.0
In-Reply-To: <JLEJKDDDJJPLMPDKAIMOKEAICBAA.kuebler@ira.uka.de>; from kuebler@ira.uka.de on Fri, Nov 29, 2002 at 01:23:37PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 29 13:37:01 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Carsten K?bler <kuebler@ira.uka.de>
Cc: Dan Dennedy <dan@dennedy.org>, Travis Griggs <tgriggs@keyww.com>, "Linux1394-Devel@Lists.   Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

* Carsten K?bler (kuebler@ira.uka.de) wrote:
> * Is an iso-channel an "1 x n" connection or a "m x n" connection?

1 x n (at least to my knowledge)... A typical use is one digital video
deck broadcasting video to several receivers.

> * Should an firewirecard be able to send and receive on the same channel?

I think this is an implementation decision of the particular
chipset. I do not think OHCI cards are capable of sending and
receiving on the same channel. (this is probably addressed in the OHCI
spec; I don't have time to check it right now...)

Regards,
Dan



