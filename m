Message-ID: <4790A1A3.3060900@s5r6.in-berlin.de>
Date: Fri, 18 Jan 2008 13:54:59 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Implementing a SBP2 device on Linux
References: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8A@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>	<478F8AA0.4070607@s5r6.in-berlin.de>
	<C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
In-Reply-To: <C1E68D9F9D8BDD46AEDBFE23D29F3A7302BA1F8D@Navajo.BLACKBIRD.BLACKBIRDTECH.COM>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: John Bowen <jbowen@BlackbirdTech.com>
Cc: linux1394-devel@lists.sourceforge.net

John Bowen wrote:
> What did you use for your disk image in endpoint.conf?  Does it really
> need an image or can I create say a 1GB file that is all zeros and let
> the target set up the partitions and format it?

I don't remember.  I will have a look whether I still got the
configuration somewhere.  My guess is that you only need a file of the
desired size; the initiator can then deal with it (e.g. could partition
and format it).
-- 
Stefan Richter
-=====-==--- ---= =--=-
http://arcgraph.de/sr/



