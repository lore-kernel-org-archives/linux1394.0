Message-ID: <3E2DD49B.5090402@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Re: Simple keyboard send app is looping...
References: <1043186820.2346.27.camel@defiant>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 15:16:07 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mike@ThePTRGroup.com
Cc: linux1394-devel@lists.sourceforge.net

Mike Anderson wrote:
> Greetings!
> 
>   Well, I'm trying to write a simple "send what I typed at the keyboard"
> application to send ISO data across the 1394 link to another computer.
> I used Travis's satget/satsend code as a model (thanks Travis!).  When I
> type my message and hit return, I get thousands of messages delivered to
> the other side.  On the plus side, the channel, length and message are
> all correct.  On the minus side, I was hoping that I'd only get one
> message -- not thousands.  Also, the cycle number is increasing.  So, I
> must be missing something in the setup sequence, or not clearing a
> packet serviced bit or something.  Can someone who knows what the heck
> they're doing with ISO take a look at this code and clue me into what's
> missing?  Once I can fix it, we can put it in the collection of example
> code for 1394.

Dan's the one who gets the credit. Correct me if I'm wrong, you want to 
type things and whenever they're entered have them transmitted and 
printed on the other side. This amounts, basically, to asynchronous 
transmission on the isoch bus. The api, right out of the box, as done in 
satsend/satget is more for continuous xmission. What's happening, is 
when you run loop_iterate, it'll do as many packets as it can to try and 
keep the buffers full. Thus, you get 1 input, and then it writes it over 
and over again to subsequent packets. You have basically two choices to 
async sending your user input:

1) Always xmit, but change the nature of xmission/reception based on 
whether you actually have user input to send or not. In this case you 
would most likely use the tag matching abilities. Any time an xmit 
callback notices that there is new user input, it would copy the user 
input to *data, set the *len, AND set *tag to something. And it would 
want to clear out the indication that there was user input, so 
subsequent callbacks didn't see it. A callback which notes that there is 
no user input, would set the tag to be something different than the 
other case, and set len to 0.

Then on the reciever side, in your recv_start() call, you'd use the tag 
match to match only the pattern of valid data packets. For example:


xmit_callback...

if(nbytes)
{
	*len = nbytes;
	memcpy(data, buffer, nbytes);
	*tag = 0;
	nbytes = 0;
}
else
{
	*len = 0;
	*tag = 1;
}
*sy = 0;
...

and in your reciever:

   if (raw1394_iso_recv_start(handle, -1, 1, 0)) {
         perror("raw1394_iso_recv_start");
         return 1;
     }

(it's the third arg that changed)

2) You could try and use the async write api. Dan said this was 
experimental, so you'll be taking a bigger chance, but doing all of us a 
bigger favor by testing it. In that case, your reciever doesn't change 
at all, but your writer does something like:

while(1)
{
	nbytes = read(0, buffer, sizeof(buffer));
	if(raw1394_iso_xmit_write(handle, buffer, nbytes, 0, 0))
	{
		perror("raw1394_iso_xmit_write");
	}
}

As near as I can tell, you don't call the init, or the start, or the 
iterate functions in this case. Or rather, you call the init but with a 
NULL handler I think.


-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




