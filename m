Message-ID: <3DE3D2D9.3090705@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Problems with new rawISO - API.
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de> <20021126044636.A10353@morpheus>  <3DE3A18A.4060806@keyww.com> <1038339896.19637.363.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 12:01:31 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: "Linux1394-Devel@Lists. \"\"Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>, kuebler@ira.uka.de

Dan Dennedy wrote:
> On Tue, 2002-11-26 at 11:30, Travis Griggs wrote:
>  > Dan, those are the programs I put together (howdysend and howdyget).
>  >
>  > Carsten, those programs are for testing ISO xmit/rcv between two PCs (or
>  > between two 1394 cards in the same PC). When they work, you should be
>  > able to start howdysend (ISOPutter) in one terminal and howdyget
>  > (ISOGetter) in another terminal. In the get terminal, you should see a
>  > quickly repeating stream of Hello World XXXXXXXX where XXXXXXXX is an
>  > incrementing hex value. Good luck.
> 
> Okay, I just tested between 2 cards, and it they are working fine for me
> too. Carsten, once you see ISOGetter/howdyget working in the console, I
> recommend you redirect the output to a text file, and then view it.
> Otherwise, the odd output to the console may deceive you.

I'd say get rid of the printf debugging statements too. :)

Maybe I'll touch these up later today (put the right return code in) and 
put them... ...somewhere.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




