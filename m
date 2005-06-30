In-Reply-To: <200506300913.j5U9Du5Y009777@netlx050.vf.utwente.nl>
References: <200506300913.j5U9Du5Y009777@netlx050.vf.utwente.nl>
Mime-Version: 1.0 (Apple Message framework v730)
Message-Id: <A946D65C-D68B-4E58-BBE1-06268A21B357@mac.com>
From: Niels <noggin@mac.com>
Subject: Re: about IPon1394
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 30 11:20:03 2005
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Yuchen -

I don't know anything about ethernet/IP, etc., but would ARP (or  
wherever ARP gets its info from) help you in this case? Or maybe a  
simple FireWire specific encapsulation of your protocol would give  
you the best performance?

Just throwing ideas around...

Good luck...

.niels

Niels Gabel -- FireWire CPU Software
Apple Computer, Inc.



On Jun 30, 2005, at 2:13 AM, Zhang Yuchen wrote:

>> I think the real question would be why are you trying to do this?
>> What is your application/problem to be solved?
>>
>> .niels
>>
>>
>
> In my case, I need to port a network protocol to IPover1394, which  
> uses the
> source MAC address in header and already works on real Ethernet.
>
>



