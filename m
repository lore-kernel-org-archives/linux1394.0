From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <14614087226.20031203000112@php-site.de>
Subject: ARM get_buf ?
In-Reply-To: <20031201210212.GA2184@admingilde.org>
References: <20031201210212.GA2184@admingilde.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  2 15:02:01 2003
Content-Type: text/plain; charset="ISO-8859-15"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello Everybody,

      I  am  trying  to  understand  the  the great ARM functionality.
      Everything  works  good,  but I don't understand the arm_get_buf
      function. What does this function do? As far as I understand ARM
      it  allocates  memory  corresponding  to  the size of the memory
      range  that's  mapped. What's done when arm_get_buf is called? I
      looked  through  the kernel sources and the rawlib sources but I
      am  not  really sure. Either it copies the memory from kernel to
      user  space  or  it  mappes  it  directly.  Corresponding to the
      function  description  it  copies  the  memory,  but there is no
      reason  to  do so. Isn't it? A direct mapping would be much more
      efficient.  Actually,  I  am  not  sure  which one is used. Does
      anybody knows this for sure?

Thank you in advance
Matthias H=E4nel





