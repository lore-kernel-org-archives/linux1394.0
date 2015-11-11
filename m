Date: Wed, 11 Nov 2015 19:32:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Message-ID: <20151111193236.47221687@kant>
In-Reply-To: <563B6A40.5090005@gmail.com>
References: <c664e63df60d2716b9757f6c771865e6@gatzka.org>
	<5311F319.5000009@hurleysoftware.com> <563B2314.9090901@mail.de>
	<20151105152732.2477bdbf@kant> <563B6A40.5090005@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan.gatzka@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 05 Stephan Gatzka wrote:
> how about some input from us? Both Ralf and I have the opinion that a 
> "green field" approach for the device handling layer isn't that overly 
> complicated.
> 
> We have a large test system in place to take over testing. I would 
> assume if our large installation base doesn't show any problems, the 
> implementation is very solid.
> 
> We are happy to contribute code, but all of us should at least have a 
> common understanding what we want to achieve and about the basic 
> architecture of that stuff.

For now, here are some unhelpfully general thoughts (as I am
inconvenienced by a flu right now and have not thoroughly reread the
discussions from Q1/2014 yet):
  - Everybody and anybody is welcome to post code.
  - There is a reviewer shortage.  The low activity around firewire core
    code in recent times had the side effect that I do not know very many
    people whose patch review would be an effective help on a short term.
    Of course, code that isn't overly complicated is perhaps also easy to
    review. :-)
  - Regression avoidance to be kept in mind.
-- 
Stefan Richter
-=====-===== =-== -=-==
http://arcgraph.de/sr/



