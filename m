Message-ID: <3DE3A18A.4060806@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Problems with new rawISO - API.
References: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de> <20021126044636.A10353@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 26 08:31:07 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Linux1394-Devel@Lists. Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

Dan Maas wrote:
> * Carsten K?bler (kuebler@ira.uka.de) wrote:
>  > I tried to use the new raw1394 iso API. I use the attached two 
> programs from
>  > this mailinglist.
>  >
>  > --> no iso transmission. isodump receive no iso transmission. I think 
> both
>  > programs should print several times "In handler" and other informations.
> 
> Right... Are you using the very latest versions of ieee1394 and libraw
> from SVN? rawiso only became functional in the last week or two.
> 
> There are no examples that I know of yet, the API is very new. I think
> Dan Dennedy is going to use rawiso for part of his DDR software.

Dan, those are the programs I put together (howdysend and howdyget).

Carsten, those programs are for testing ISO xmit/rcv between two PCs (or 
between two 1394 cards in the same PC). When they work, you should be 
able to start howdysend (ISOPutter) in one terminal and howdyget 
(ISOGetter) in another terminal. In the get terminal, you should see a 
quickly repeating stream of Hello World XXXXXXXX where XXXXXXXX is an 
incrementing hex value. Good luck.

I sent out a report on the other sample programs I had posted (satsend 
and satget), the ones that actually upt a meaningful amount of data on 
the bus on multiple channels. I don't know if you saw that Dan? 
Basically, you were right about the block in read(), I switched to 
poll/select, it still blocks, but now in poll.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




