Subject: Re: Sintax error in the package linux-firewire-utils-master
References: <CA+x_Kz1JWKe9sGx4Mj3FLX1_yLMDRHsMkY8tX8a1HB55PLJdow@mail.gmail.com>
From: Clemens Ladisch <clemens@ladisch.de>
Message-ID: <56157B22.2050408@ladisch.de>
Date: Wed, 7 Oct 2015 22:05:54 +0200
MIME-Version: 1.0
In-Reply-To: <CA+x_Kz1JWKe9sGx4Mj3FLX1_yLMDRHsMkY8tX8a1HB55PLJdow@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gabriele Gallani <gabriele.gallani94@gmail.com>, linux1394-devel@lists.sourceforge.net

Gabriele Gallani wrote:
> I have this problem during the command configure on the terminal.
>
> # ./configure.ac

The configure script is named "configure", not "configure.ac".

If you are not using a released package but a raw source code archive,
then you are supposed to know how to generate this script. (autoreconf)


Regards,
Clemens



