Message-ID: <4252FB57.90909@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] firmware version
References: <4250F87D.9060800@joow.be> <4250FCDE.8040607@joow.be> <20050405173848.GU1111@conscoop.ottawa.on.ca>
In-Reply-To: <20050405173848.GU1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr  5 13:56:04 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Jody McIntyre wrote:

>On Mon, Apr 04, 2005 at 10:37:50AM +0200, Pieter Palmers wrote:
>  
>
>>now with the test program attached
>>    
>>
>
>OK, so what's this program supposed to do?  For me, with 1273 or 1270:
>  
>
it just should receive any iso stream sent to it, and display a packet 
counter.
 so basically it it should be possible to do this between PC's too.

The CMP procedure is to get the bebob device to start sending this iso 
stream. You can comment it out, and hardcode a channel number instead.
if you have an other device sending on an iso channel, it should work.

>$ ./test-freebob-iso -b 100 -i 10 -p 1024
>Init ISO receive handler...
>   other mode (BUFFER=100,PACKET_MAX=1024,IRQ=10)...
>Start ISO receive...
>Create CMP connection...
>Connect failed, reverting to broadcast channel 63.
>Running raw1394_loop_iterate()...
>(hangs until killed)
>
>Of course, I don't have a BeBob device :(  Can you reproduce the problem
>with a simple program sending an ISO stream between two PCs?
>
>Thanks,
>Jody
>
>
>-------------------------------------------------------
>SF email is sponsored by - The IT Product Guide
>Read honest & candid reviews on hundreds of IT Products from real users.
>Discover which products truly live up to the hype. Start reading now.
>http://ads.osdn.com/?ad_id=6595&alloc_id=14396&op=click
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel
>
>  
>




