using System;

namespace WSUniversalLib
{
    public class Calculation
    {
        public int GetQuantityForOrder(int categoryId, int supplierId, int count,
            float price, float discount)
        {
            if (count <= 0 || !(price > 0) || float.IsInfinity(price) ||
                !(discount >= 0 && discount <= 100))
                return -1;

            decimal factor;
            switch (categoryId)
            {
                case 1:
                    factor = 1.15m;
                    break;
                case 2:
                    factor = 1.40m;
                    break;
                case 3:
                    factor = 2.05m;
                    break;
                default: return -1;
            }

            if (supplierId != 1 && supplierId != 2)
                return -1;

            decimal loss = supplierId == 1 ? 0.003m : 0.0012m;
            if (discount == 100)
                return 0;

            try
            {
                decimal unitPrice = (decimal)price * (1m - (decimal)discount / 100m);
                decimal quantity = count * unitPrice * factor / (1m - loss);
                // Очень малые положительные float могут стать нулём при переводе в decimal.
                return quantity > int.MaxValue ? -1 : Math.Max(1, (int)Math.Ceiling(quantity));
            }
            catch (OverflowException)
            {
                return -1;
            }
        }
    }
}

