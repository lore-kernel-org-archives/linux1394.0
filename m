Subject: Re: Re: Bus reset problem in IP/1394.Linux able to ping  XP
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030425100855.17072.qmail@webmail25.rediffmail.com>
References: <20030425100855.17072.qmail@webmail25.rediffmail.com>
Message-Id: <1051289942.7574.2903.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 25 10:00:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ramanathan Ramakrishnan <asm2raja@rediffmail.com>
Cc: rajamd@india.hp.com, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-04-25 at 03:08, Ramanathan Ramakrishnan wrote:
> hi steve ,
>   thanx for ur reply.i will send out the patch by next week.i 
> tried out ur suggestion by putting a while(1) loop around the 
Hmmm.  I don't recall saying that.

> channel validity checking part in the code
> here is what i had done
> 
>   if(bc&oxc0000000)==0xc0000..)
>   {
> 
>      while(1)
>      {
>        /*commented out iso_shutdown()*/
>        iso_recv_init(...)
>      }
>   }

When the valid bit is cleared your while loop will never execute.  Not
to mention you really don't want a while(1) loop here in the first
place.  I'm currently trying wrap-up the link fragmentation stuff at the
moment.  It will include a change to how the ISO context is allocate. 
It still wont be technically right but it may fix your problem.

> 
> but this did not work out.is the function recv_init() for starting 
> iso reception again?.what is the way to prevent a iso shutdown on 
> a reset stuck up on this for one week.

The root of the problem is that the Linux box is not getting the valid
bit set in it local copy of broadcast_channel register in the CSR.  If
the valid bit is cleared then eth1394 will not re-allocate the ISO
receive context.

If you have access to a 1394 protocol analyzer, you should be able to
watch what is happening when a bus reset occurs.  Find out which node is
the IRM after the bus reset, determine if that node sends out a write
request packet that set the valid bit in the broadcast_channel
register.  If not, determine why not.  If it does set the bit, then
determine why the Linux box fails to set it internally.


> regards
> Ramanathan.R
> 

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




