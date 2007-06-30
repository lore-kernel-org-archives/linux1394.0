Message-ID: <468619F9.60100@s5r6.in-berlin.de>
Date: Sat, 30 Jun 2007 10:53:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH v3] firewire: Document userspace ioctl interface.
References: <11823040211710-git-send-email-krh@redhat.com>	
	<467AF8C2.80709@s5r6.in-berlin.de>	
	<tkrat.753829480866f674@s5r6.in-berlin.de>	
	<467B0A36.5010106@s5r6.in-berlin.de>	
	<tkrat.ae0f567efe19610e@s5r6.in-berlin.de>
	<59ad55d30706242022o58f172a0m8ca1137af05ce300@mail.gmail.com>
In-Reply-To: <59ad55d30706242022o58f172a0m8ca1137af05ce300@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: Randy Dunlap <rdunlap@xenotime.net>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
[fw_cdev_add_descriptor]
> The key field is just bitwise or'ed with the offset value computed
> when laying out the blocks, and  should be on the form 0xXX000000.

OK, I'll commit with

@key:	Upper 8 bits of root directory pointer
...
The @key field specifies the upper 8 bits of the descriptor root
directory pointer and the @data and @length fields specify the contents.
The @key should be of the form 0xXX000000. The offset part of the root
directory entry will be filled in by the kernel.
-- 
Stefan Richter
-=====-=-=== -==- ====-
http://arcgraph.de/sr/



