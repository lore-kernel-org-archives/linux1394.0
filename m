Message-ID: <4044D78C.8050507@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301225323.12070.qmail@web60301.mail.yahoo.com> <4043C797.3020909@bitplanet.net> <20040302084238.GA15222@localhost>
In-Reply-To: <20040302084238.GA15222@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 11:04:09 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Arne Caspari wrote:
> Reply to the mail from Kristian H?gsberg (krh@bitplanet.net):
> 
>>If you need to sniff the communication between the PC and the 410, and 
>>don't have access to a professional sniffer, I can recommend
>>
>>	http://bitplanet.net/nosy
> 
> I found that nosy has problems with isochronous transmissions. It often completely locks 
> the kernel if isoch transactions are in progress. 
> 
> I did not have the time to take a deeper look into it ( I will do in the future ) but maybe 
> anybody already has an idea what the problem is. 

I've seen this myself, but I haven't debugged it much either.  I usually 
just use nosy for sniffing asynchronous traffic and use regular raw1394 
for receiving isochronous traffic.

Kristian



