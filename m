From: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <1241352715.20040729192147@php-site.de>
Subject: Re: generic bandwidth restriction?
In-Reply-To: <200407290045.i6T0j0C3032182@einhorn.in-berlin.de>
References: <15649.1091028269@www36.gmx.net>
 <200407290045.i6T0j0C3032182@einhorn.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 29 10:21:15 2004
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hello Stefan,

Attachments: <none>
Thursday, July 29, 2004, 3:47:27 AM, you wrote:

> [lowering gap count]
>> This was my solution, cause the Gap was 63 ;)
>> Actually, I don't understand this behaviour. I assume it's because of
>> isochronous transfers are preffered.

> No, gap count and isochronous transactions do not influence each
> other (except for the neglectible fact that there is at least a
> subaction gap before each cycle start packet). Isochronous stream
> packets are only separated by a short isochronous gap.

I  realized  the  same problems. Is there any reason why the linux1394
stack  did  not  implement the gap count optimization? If you only see
the packages on the bus, it's like asynchronous transfer is restricted
to  the  isochronous  bandwidth. The reason is obvious because the gap
count  63  is  beyond  the  125=B5s  cycle  but the stack forces to send
packages in the defined cycle. That's what I saw on the bus and in the
code  (ieee1394core.c where the response packages are chained into the
package list). Is this behavior right? I don't think so, the IEEE 1394
spec says to wait until the gap count is reached.

cheers
Matthias H=E4nel


=20





