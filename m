From: =?iso-8859-1?Q?Carsten_K=FCbler?= <kuebler@ira.uka.de>
Subject: AW: Problems with new rawISO - API.
Message-ID: <JLEJKDDDJJPLMPDKAIMOKEAICBAA.kuebler@ira.uka.de>
MIME-Version: 1.0
In-Reply-To: <1038339896.19637.363.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 29 04:25:13 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Travis Griggs <tgriggs@keyww.com>
Cc: "Linux1394-Devel@Lists.   Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

Hello Dan,

> > Carsten, those programs are for testing ISO xmit/rcv between
> two PCs (or
> > between two 1394 cards in the same PC). When they work, you should be
> > able to start howdysend (ISOPutter) in one terminal and howdyget
> > (ISOGetter) in another terminal. In the get terminal, you should see a
> > quickly repeating stream of Hello World XXXXXXXX where XXXXXXXX is an
> > incrementing hex value. Good luck.
>
> Okay, I just tested between 2 cards, and it they are working fine for me
> too. Carsten, once you see ISOGetter/howdyget working in the console, I
> recommend you redirect the output to a text file, and then view it.
> Otherwise, the odd output to the console may deceive you.

Ok, that was my mistake. I tried to send and receive with the same
firewirecard. That doesn't work.
howdyget iterates in the eventloop, but receives nothing. Using two
different computers

A short question:
* Is an iso-channel an "1 x n" connection or a "m x n" connection?
* Should an firewirecard be able to send and receive on the same channel?

Thanks
  Carsten




