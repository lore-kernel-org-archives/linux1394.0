Message-ID: <50E4A3E5.8080304@gmail.com>
Date: Wed, 02 Jan 2013 22:17:25 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: IPv6 over Firewire
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: stefanr@s5r6.in-berlin.de

So, I have the IPv6 code up and running between my two Linux boxes.

Stefan, you mentioned that you can test it against MacOS. If anyone else 
has the possibility to test IPv6 over Firewire against other 
implementations, that would be great.

The code currently employs a lot of code duplication with respect to the 
IPv6/ARP stuff. This is right now by intention to minimize the chance to 
break the IPv4 code. In addition, I can add some instrumentation more 
easily if something goes wrong.

But nevertheless I would now post the code "as is" just make the first 
smoke tests against at least one different implementation. A simple 
ping6 should be enough. If that works out fine, I'll cleanup the code 
and repost it in a digestible form.

So if nobody has any objections, I'll post it tomorrow. Please note that 
the code was built in the netdev tree because I had to change more in 
the neighbor discovery code of Linux than in the firewire_net driver. So 
I don't know if the patch will apply cleanly in linux1394. If that's a 
no go, please let me know and I'll merge the stuff into linux1394.

Regards,

Stephan



