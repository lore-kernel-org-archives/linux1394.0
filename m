Subject: Re: Async Stream Packtes
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1038419561.3de506699a33c@webmail.inf.ufsc.br>
References: <1038419561.3de506699a33c@webmail.inf.ufsc.br>
Message-Id: <1038422651.1673.146.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 27 10:46:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Leonardo Soares Paulino <soares@inf.ufsc.br>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2002-11-27 at 09:52, Leonardo Soares Paulino wrote:
> Hi,
> 
>  I'm developing a linux driver over ieee1394 and I have a problem...
> 
>  I need send async buffers over 100k and I am using some like that:
> 
> send(void *buffer, int size) {
>    
>    int offset = 0;
>    while (size > 0) {
> 
>       hpsb_write(host, node, generation, addr, buffer + offset, length);
>       size -= 2048;
>       offset += 2048;
>   }
> }
> 
>  I obtain just 3.8 Mpbs....... Can I (and how) use Async Stream Packets??? Any 
> Idea or example??

Async. stream packets won't improve your bandwidth.  They follow the
same arbitration rules as all other async requests.  Not to mention you
lose notification if the intended receiver does not get the packet (CRC
error, receiver busy, etc.).  If your code knows the destination of your
data, write packets are preferred mechanism to use.

Another temporary problem with async. streams is that they are not
implemented in the SVN repository.  I've posted a couple patches in the
past that include async. stream support, but those patches have broken
things too badly to be fully accepted.  I've been trying to clean things
up and fix bugs on that patch on an "as time permits" basis.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




