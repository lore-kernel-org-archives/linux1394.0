From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] pcilynx: add_card: reduce stack usage
Message-ID: <20050202182910.GB21958@conscoop.ottawa.on.ca>
References: <41FDAF7A.2050901@osdl.org>
Mime-Version: 1.0
In-Reply-To: <41FDAF7A.2050901@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  2 10:31:38 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org, andreas.bombe@munich.netsurf.de

On Sun, Jan 30, 2005 at 08:09:30PM -0800, Randy.Dunlap wrote:
> 
> pcilynx: reduce stack usage in add_card(),
> from 800 to 308 bytes (on i386), by dynamically allocating
> 	struct i2c_adapter i2c_adapter;  /* 492 bytes */

Looks good, works fine with my pcilynx.  I've applied this to my tree
and will send it upstream early next week.  Can someone put it in SVN?

Thanks,
Jody

> 
> Signed-off-by: Randy Dunlap <rddunlap@osdl.org>
> 
> diffstat:=
>  drivers/ieee1394/pcilynx.c |   29 ++++++++++++++++++-----------
>  1 files changed, 18 insertions(+), 11 deletions(-)

> 
> diff -Naurp ./drivers/ieee1394/pcilynx.c~pcilynx_stack ./drivers/ieee1394/pcilynx.c
> --- ./drivers/ieee1394/pcilynx.c~pcilynx_stack	2005-01-27 19:43:50.000000000 -0800
> +++ ./drivers/ieee1394/pcilynx.c	2005-01-30 19:47:42.445804424 -0800
> @@ -1521,10 +1521,6 @@ static int __devinit add_card(struct pci
>          int i;
>          int error;
>  
> -        /* needed for i2c communication with serial eeprom */
> -        struct i2c_adapter i2c_adapter;
> -        struct i2c_algo_bit_data i2c_adapter_data;
> -
>          error = -ENXIO;
>  
>          if (pci_set_dma_mask(dev, 0xffffffff))
> @@ -1796,9 +1792,17 @@ static int __devinit add_card(struct pci
>  
>          if (!skip_eeprom)
>          {
> -                i2c_adapter = bit_ops;
> +        	/* needed for i2c communication with serial eeprom */
> +        	struct i2c_adapter *i2c_ad;
> +        	struct i2c_algo_bit_data i2c_adapter_data;
> +
> +        	error = -ENOMEM;
> +		i2c_ad = kmalloc(sizeof(struct i2c_adapter), SLAB_KERNEL);
> +        	if (!i2c_ad) FAIL("failed to allocate I2C adapter memory");
> +
> +		memcpy(i2c_ad, &bit_ops, sizeof(struct i2c_adapter));
>                  i2c_adapter_data = bit_data;
> -                i2c_adapter.algo_data = &i2c_adapter_data;
> +                i2c_ad->algo_data = &i2c_adapter_data;
>                  i2c_adapter_data.data = lynx;
>  
>  		PRINTD(KERN_DEBUG, lynx->id,"original eeprom control: %d",
> @@ -1808,8 +1812,9 @@ static int __devinit add_card(struct pci
>          	lynx->i2c_driven_state = 0x00000070;
>          	reg_write(lynx, SERIAL_EEPROM_CONTROL, lynx->i2c_driven_state);
>  
> -        	if (i2c_bit_add_bus(&i2c_adapter) < 0)
> +        	if (i2c_bit_add_bus(i2c_ad) < 0)
>          	{
> +			kfree(i2c_ad);
>  			error = -ENXIO;
>  			FAIL("unable to register i2c");
>          	}
> @@ -1825,13 +1830,13 @@ static int __devinit add_card(struct pci
>  #ifdef CONFIG_IEEE1394_VERBOSEDEBUG
>                          union i2c_smbus_data data;
>  
> -                        if (i2c_smbus_xfer(&i2c_adapter, 80, 0, I2C_SMBUS_WRITE, 0, I2C_SMBUS_BYTE,NULL))
> +                        if (i2c_smbus_xfer(i2c_ad, 80, 0, I2C_SMBUS_WRITE, 0, I2C_SMBUS_BYTE,NULL))
>                                  PRINT(KERN_ERR, lynx->id,"eeprom read start has failed");
>                          else
>                          {
>                                  u16 addr;
>                                  for (addr=0x00; addr < 0x100; addr++) {
> -                                        if (i2c_smbus_xfer(&i2c_adapter, 80, 0, I2C_SMBUS_READ, 0, I2C_SMBUS_BYTE,& data)) {
> +                                        if (i2c_smbus_xfer(i2c_ad, 80, 0, I2C_SMBUS_READ, 0, I2C_SMBUS_BYTE,& data)) {
>                                                  PRINT(KERN_ERR, lynx->id, "unable to read i2c %x", addr);
>                                                  break;
>                                          }
> @@ -1843,7 +1848,7 @@ static int __devinit add_card(struct pci
>  
>                          /* we use i2c_transfer, because i2c_smbus_read_block_data does not work properly and we
>                             do it more efficiently in one transaction rather then using several reads */
> -                        if (i2c_transfer(&i2c_adapter, msg, 2) < 0) {
> +                        if (i2c_transfer(i2c_ad, msg, 2) < 0) {
>                                  PRINT(KERN_ERR, lynx->id, "unable to read bus info block from i2c");
>                          } else {
>                                  int i;
> @@ -1863,13 +1868,15 @@ static int __devinit add_card(struct pci
>                                  {
>                                          PRINT(KERN_DEBUG, lynx->id, "read a valid bus info block from");
>                                  } else {
> +					kfree(i2c_ad);
>  					error = -ENXIO;
>  					FAIL("read something from serial eeprom, but it does not seem to be a valid bus info block");
>                                  }
>  
>                          }
>  
> -                        i2c_bit_del_bus(&i2c_adapter);
> +                        i2c_bit_del_bus(i2c_ad);
> +			kfree(i2c_ad);
>                  }
>          }
>  


-- 



