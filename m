Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <1120082086.25002.119.camel@kino.dennedy.org>
References: <163ec726baf19bf0145f7b7b2d9558b3@key.net> <1119921026.19799.43.camel@kino.dennedy.org> <1119927107.19799.53.camel@kino.dennedy.org> <1119928926.19799.55.camel@kino.dennedy.org> <1119931179.19799.70.camel@kino.dennedy.org> <251f9c45219c0838378f383a0385a8f3@key.net> <1120082086.25002.119.camel@kino.dennedy.org>
Message-Id: <b09a031e5d7843dd86eb1684e66808a8@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: latest svn commits fail quick on test program
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 29 17:28:32 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Jun 29, 2005, at 14:54, Dan Dennedy wrote:

> On Wed, 2005-06-29 at 13:56 -0700, Travis Griggs wrote:
>> I'd like to get a working system, with the parameters. I know that old
>> stuff works with this program, but intermittently dies. I've been
>
> I don't know what "old stuff" is; maybe a 2.4 kernel, which I did not
> test? Like I said, I tested ieee1394 trunk revisions up to a year old 
> on
> kernel 2.6.12 all with the same behaviour.

Sorry for the confusion. This was not that old. It was a 2.6.11 with 
some version of the driver. However, with all the darts I've been 
throwing, it may well be that one of the changes made in the interim 
was playing around with the prebuffer parameter.

>
>> slinging various versions around for the last day or so. Just adding 
>> to
>> my confusion. I thought I'd try to remove some of the variability and
>> go to a stock Debian kernel. Debian "testing" has 2.6.11 now. With 157
>> of libraw, the lotsasend program I posted dies instantly.
>
> Of course, because it prebuffers buf_packets.

Thanks for pointing this out. It turns out that my test program was not 
a good representative of our application program in this regard. It 
prebuffers 0 packets. Whereas the lotsasend, at some point, maybe from 
the beginning, maybe not, did not. This explains why the application 
was kind of working, but the test was failing. I've now got the test 
program (with the change you suggested as well as changing q size to 16 
and irq to 4 (again... going back to matching the application program)) 
working fine on two test boxen, talking to each other. I'll let them 
run overnight and see what happens.

Now I've just got to figure out why reception in the application 
program has ceased to work, while it works fine in test environment. :(

>
>> Dan, can you confirm that the lotsasend program as posted dies
>> regularly for you too? Across a variety of configurations? I think you
>> said that. But I want to confirm. Once upon a time, that program
>> happily traded data between 3 Linux configurations, 4 channels per.
>
> Yes, but I know how to make it stop doing that if not a full 
> explanation
> for why at this time.
>
>> I could trying all kind of version configurations to get the stuff to
>> sync up, and wrap my arms tightly around it if I find it, or at this
>> point, it just seems better to start building libraw with printfs in
>> it, using the latest kernel/driver.
>
> I have a change in my working copy of ieee1394 trunk that will let you
> use -1 for the prebuffer, and it will not fail to start. However, I 
> have
> hesitated to commit it because I wanted to find the root cause.
>
> You can either apply the patch below, or simply use buf_packets-1 for
> the prebuffer param on raw1394_iso_xmit_start(), or wait for me to
> figure out the root cause.

Do you see any problem with just using the 0 for prebuffer? The whole 
prebuffer packets is just at first when it's getting going right? Once 
emptied, I assume it never comes into play again.


--
Travis Griggs
Objologist
My Other Machine runs OSX. But then... so does this one.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




