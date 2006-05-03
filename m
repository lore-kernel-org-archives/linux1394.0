Message-ID: <445858BB.6030003@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] sample rate
References: <443C3C3F.9060402@monom.org> <444BCF08.2090800@monom.org> <200605030027.32498.wagi@monom.org>
In-Reply-To: <200605030027.32498.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  3 00:18:05 2006
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: freebob-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Daniel Wagner wrote:
>> Unfortunately, I have found another problem:
> 
> I think I have identified the source of the problem. As it seems the device 
> sends two AV/C responses to the one request! I'm not sure if the device 
> behaves correctly but unfortunately the standard allows this:

The request I send to the device is not addressed correctly. I am 
sending a signal source to the music subunit and the unit and the music 
subunit answer this request. This is a bug in the firmware. Though I can 
address the request to the unit only and everything should work then. 
Luckily, that means there is no need for more than one responses. :)

Sorry for the noise.

cheers,
daniel



